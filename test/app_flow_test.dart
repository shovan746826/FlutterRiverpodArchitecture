import 'package:bs23/core/config/network/api_exception.dart';
import 'package:bs23/core/global/global_features/repository/token_storage.dart';
import 'package:bs23/core/global/util/local_auth.dart';
import 'package:bs23/features/dashboard/model/request/update_trx_request_body.dart';
import 'package:bs23/features/dashboard/model/response/transaction_list_response_model.dart';
import 'package:bs23/features/dashboard/model/response/update_tex_response_model.dart';
import 'package:bs23/features/dashboard/presentation/component/dashboard_component.dart';
import 'package:bs23/features/dashboard/repository/dashboard_repository.dart';
import 'package:bs23/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeStorage implements TokenStorage {
  FakeStorage([this.token]);
  String? token;
  @override
  Future<String?> read() async => token;
  @override
  Future<void> write(String token) async => this.token = token;
  @override
  Future<void> clear() async => token = null;
}

class FakeRepository implements DashboardRepository {
  bool fail = false;
  final sent = <UpdateTrxRequestBody>[];

  @override
  Future<List<TransactionListResponseModel>> getTransactionList() async {
    if (fail) throw const ApiException('No connection');
    return [
      for (var i = 1; i <= 30; i++)
        TransactionListResponseModel(reference: i, merchantName: 'shop $i'),
    ];
  }

  @override
  Future<UpdateTexResponseModel> updateTrxStatus({
    required UpdateTrxRequestBody body,
  }) async {
    if (fail) throw const ApiException('No connection');
    sent.add(body);
    return UpdateTexResponseModel(id: 1);
  }
}

class FakeLocalAuth implements LocalAuth {
  LocalAuthResult result = LocalAuthResult.success;
  @override
  Future<LocalAuthResult> authenticate() async => result;
}

void main() {
  late FakeStorage storage;
  late FakeRepository repository;
  late FakeLocalAuth localAuth;

  setUp(() {
    storage = FakeStorage('saved');
    repository = FakeRepository();
    localAuth = FakeLocalAuth();
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> openApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1125, 2550);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        retry: noAutomaticRetry,
        overrides: [
          tokenStorageProvider.overrideWithValue(storage),
          dashboardRepositoryProvider.overrideWithValue(repository),
          localAuthProvider.overrideWithValue(localAuth),
        ],
        child: const MyApp(),
      ),
    );
    await settle(tester);
  }

  testWidgets('sign in opens the dashboard and sign out leaves it', (
    tester,
  ) async {
    storage.token = null;
    await openApp(tester);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'user@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.pump();
    await tester.tap(find.text('Sign In'));
    await settle(tester);
    expect(find.text('Transaction List'), findsOneWidget);
    expect(storage.token, isNot(anyOf(contains('user'), contains('123456'))));

    await tester.tap(find.byTooltip('Sign out'));
    await settle(tester);
    expect(find.text('Sign In'), findsOneWidget);
    expect(storage.token, isNull);
  });

  testWidgets('search survives the keyboard action and can be cleared', (
    tester,
  ) async {
    await openApp(tester);
    await tester.enterText(find.byType(TextField), 'shop 27');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await settle(tester);
    expect(find.byType(TransactionCard), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await settle(tester);
    expect(find.text('shop 1'), findsOneWidget);
  });

  testWidgets('a failed load can be retried', (tester) async {
    repository.fail = true;
    await openApp(tester);
    expect(find.text('No connection'), findsOneWidget);

    repository.fail = false;
    await tester.tap(find.text('Retry'));
    await settle(tester);
    expect(find.text('shop 1'), findsOneWidget);
  });

  testWidgets('a failed refresh keeps the list', (tester) async {
    await openApp(tester);
    repository.fail = true;
    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await settle(tester);
    expect(find.text('shop 1'), findsOneWidget);
    expect(find.text('No connection'), findsOneWidget);
  });

  testWidgets('approval updates the list and survives a refresh', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('shop 1'));
    await settle(tester);
    await tester.tap(find.text('Approve'));
    await settle(tester);
    await tester.tap(find.text('Confirm'));
    await settle(tester);
    expect(repository.sent.single.action, 'Approved');
    expect(find.text('Approve'), findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await settle(tester);
    expect(find.text('APPROVED'), findsOneWidget);
    await tester.fling(find.byType(ListView), const Offset(0, 400), 1000);
    await settle(tester);
    expect(find.text('APPROVED'), findsOneWidget);
  });

  testWidgets('declining or missing biometrics sends nothing', (tester) async {
    await openApp(tester);
    await tester.tap(find.text('shop 1'));
    await settle(tester);

    await tester.tap(find.text('Reject'));
    await settle(tester);
    await tester.tap(find.text('Not Now'));
    await settle(tester);

    localAuth.result = LocalAuthResult.unavailable;
    await tester.tap(find.text('Reject'));
    await settle(tester);
    await tester.tap(find.text('Confirm'));
    await settle(tester);
    expect(find.textContaining('Set up fingerprint'), findsOneWidget);
    expect(repository.sent, isEmpty);
  });
}
