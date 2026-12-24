import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/generated/l10n.dart';
import 'package:jplayer/src/l10n/intl_message.dart';

void main() {
  test('dynamic messages use the upstream locale catalog', () async {
    await S.load(const Locale('fr'));
    expect(tr('Add a podcast'), 'Ajouter un podcast');
    expect(
      tr('The feed server answered HTTP {status}.', {'status': 503}),
      'Le serveur du flux a répondu HTTP 503.',
    );

    await S.load(const Locale('de'));
    expect(tr('Add a podcast'), 'Add a podcast');
  });

  test('plural messages follow the selected Intl locale', () async {
    await S.load(const Locale('fr'));
    expect(trn(0, '{count} album', '{count} albums'), '0 album');
    expect(trn(2, '{count} album', '{count} albums'), '2 albums');

    await S.load(const Locale('en'));
    expect(trn(0, '{count} album', '{count} albums'), '0 albums');
  });
}
