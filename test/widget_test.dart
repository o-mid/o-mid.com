import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  late Map<String, dynamic> copy;

  setUpAll(() {
    copy = jsonDecode(File('assets/translations/en.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  test('hero leads with the public line and Athens', () {
    expect(
      copy['description'],
      'I build AI agents and wallet products where people approve what happens before it happens.',
    );
    expect(copy['subDescription'], contains('Athens'));
    expect(copy['subDescription'], contains('remote'));
    expect(jsonEncode(copy).toLowerCase(), isNot(contains('dubai')));
  });

  test('BlockLabs role is not current and has no invented end date', () {
    final experiences = (copy['experiences'] as List).cast<Map<String, dynamic>>();
    final blockLabs = experiences.firstWhere(
      (experience) => experience['company'] == 'BlockLabs',
    );
    expect(blockLabs['isPresent'], isFalse);
    expect(blockLabs.containsKey('endYear'), isFalse);
    expect(blockLabs.containsKey('endMonth'), isFalse);
    expect(blockLabs['description'], contains('ended'));
    expect(copy['aboutDescription'], isNot(contains('I work on Best Wallet')));
    expect(copy['aboutDescription'], contains('That role has ended.'));
  });

  test('projects include the public GitHub work', () {
    final projects = (copy['projects'] as List).cast<Map<String, dynamic>>();
    final names = projects.map((project) => project['name']).toList();
    expect(
      names,
      containsAll([
        'SignSight',
        'Guardrail Agent',
        'MCP Connector Kit',
        'go-sse-relay',
        'Contract Ops',
      ]),
    );
    expect(
      projects.firstWhere((project) => project['name'] == 'SignSight')['url'],
      'https://github.com/o-mid/SignSight',
    );
  });

  test('resume link is the local PDF, not the missing o-mid.com path', () {
    final resumes = (copy['resumes'] as List).cast<Map<String, dynamic>>();
    expect(resumes.single['url'], 'resume/Omid_Mirzaei_CV.pdf');
    expect(File('web/resume/Omid_Mirzaei_CV.pdf').existsSync(), isTrue);
    expect(File('resume/Omid_Mirzaei_CV.pdf').existsSync(), isTrue);
  });
}
