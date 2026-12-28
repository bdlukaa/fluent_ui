import 'package:example/widgets/code_snippet_card.dart';
import 'package:example/widgets/page.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:material_ui/material_ui.dart' as m;

class TilesPage extends StatefulWidget {
  const TilesPage({super.key});

  @override
  State<TilesPage> createState() => _TilesPageState();
}

class _TilesPageState extends State<TilesPage> with PageMixin {
  final shuffledIcons = WindowsIcons.allIcons.values.toList()..shuffle();

  // first
  final firstController = ScrollController();
  String firstSelected = '';

  // second
  final secondController = ScrollController();
  List<String> selected = [];

  // third
  String thirdSelected = '';
  final thirdController = ScrollController();

  late final List<String> reorderableContacts = contacts.take(6).toList();

  // between lists
  late final transferableContacts = <Key, List<String>>{
    const ValueKey('contacts'): contacts.skip(6).take(8).toList(),
    const ValueKey('favorites'): contacts.skip(14).take(2).toList(),
  };

  @override
  Widget build(final BuildContext context) {
    final theme = FluentTheme.of(context);
    return ScaffoldPage.scrollable(
      header: const PageHeader(title: Text('Tiles')),
      children: [
        description(
          content: const Text(
            'A windows-styled list tile. Usually used inside a ListView',
          ),
        ),
        subtitle(content: const Text('Basic ListView with selectable tiles')),
        CodeSnippetCard(
          codeSnippet: '''
String selectedContact = '';

const contacts = ['Kendall', 'Collins', ...];

ListView.builder(
  itemCount: contacts.length,
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile.selectable(
      title: Text(contact),
      selected: selectedContact == contact,
      onSelectionChange: (v) => setState(() => selectedContact = contact),
    );
  }
),''',
          child: Container(
            height: 400,
            width: 350,
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.resources.surfaceStrokeColorDefault,
              ),
            ),
            child: ListView.builder(
              controller: firstController,
              shrinkWrap: true,
              itemCount: contacts.length,
              itemBuilder: (final context, final index) {
                final contact = contacts[index];
                return ListTile.selectable(
                  title: Text(contact),
                  selected: firstSelected == contact,
                  onSelectionChange: (final v) {
                    setState(() => firstSelected = contact);
                  },
                );
              },
            ),
          ),
        ),
        subtitle(
          content: const Text('ListViewItems with many properties applied'),
        ),
        CodeSnippetCard(
          codeSnippet: '''
List<String> selectedContacts = [];

const contacts = ['Kendall', 'Collins', ...];

ListView.builder(
  itemCount: contacts.length,
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile.selectable(
      title: Text(contact),
      selected: selectedContacts.contains(contact),
      selectionMode: ListTileSelectionMode.multiple,
      onSelectionChange: (selected) {
        setState(() {
          if (selected) {
            selectedContacts.add(contact);
          } else {
            selectedContacts.remove(contact);
          }
        });
      },
    );
  }
),''',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 400,
                width: 350,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: theme.resources.surfaceStrokeColorDefault,
                  ),
                ),
                child: ListView.builder(
                  controller: secondController,
                  shrinkWrap: true,
                  itemCount: contacts.length,
                  itemBuilder: (final context, final index) {
                    final contact = contacts[index];
                    return ListTile.selectable(
                      leading: const m.CircleAvatar(radius: 15),
                      title: Text(contact),
                      subtitle: const Text('With a custom subtitle'),
                      trailing: Icon(shuffledIcons[index]),
                      selectionMode: ListTileSelectionMode.multiple,
                      selected: selected.contains(contact),
                      onSelectionChange: (final selected) {
                        setState(() {
                          if (selected) {
                            this.selected.add(contact);
                          } else {
                            this.selected.remove(contact);
                          }
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        subtitle(content: const Text('ListViewItems with images')),
        CodeSnippetCard(
          codeSnippet: '''
String selectedContact = '';

const contacts = ['Kendall', 'Collins', ...];

ListView.builder(
  itemCount: contacts.length,
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile.selectable(
      leading: SizedBox(
        height: 100,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: ColoredBox(
            color: Colors.accentColors[index ~/ 20],
            child: const Placeholder(),
          ),
        ),
      ),
      title: Text(contact),
      subtitle: const Text('With a custom subtitle'),
      selectionMode: ListTileSelectionMode.single,
      selected: selectedContact == contact,
      onSelectionChange: (v) => setState(() => selectedContact = contact),
    );
  }
),''',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 400,
                width: 550,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: theme.resources.surfaceStrokeColorDefault,
                  ),
                ),
                child: ListView.builder(
                  controller: thirdController,
                  shrinkWrap: true,
                  itemCount: contacts.length,
                  itemBuilder: (final context, final index) {
                    final contact = contacts[index];
                    return ListTile.selectable(
                      leading: SizedBox(
                        height: 100,
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: ColoredBox(
                            color: Colors.accentColors[index ~/ 20],
                            child: const Placeholder(),
                          ),
                        ),
                      ),
                      title: Text(contact),
                      subtitle: const Text('With a custom subtitle'),
                      selected: thirdSelected == contact,
                      onSelectionChange: (final selected) {
                        setState(() {
                          if (selected) {
                            thirdSelected = contact;
                          }
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        subtitle(content: const Text('Reorderable list')),
        description(
          content: const Text(
            'Drag an item to move it, or focus it and press Alt + Shift + Up or '
            'Down. On touch devices, long-press an item before dragging it. '
            'Press Escape or the right mouse button to cancel a drag.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
final contacts = <String>['Kendall', 'Collins', ...];

ReorderableListView.builder(
  itemCount: contacts.length,
  onReorderItem: (oldIndex, newIndex) {
    setState(() {
      final contact = contacts.removeAt(oldIndex);
      contacts.insert(newIndex, contact);
    });
  },
  itemBuilder: (context, index) {
    final contact = contacts[index];
    return ListTile(
      key: ValueKey(contact),
      title: Text(contact),
      trailing: Button(
        onPressed: () {},
        child: const Text('Call'),
      ),
      onPressed: () {},
    );
  },
)''',
          child: Container(
            height: 300,
            width: 350,
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.resources.surfaceStrokeColorDefault,
              ),
            ),
            child: ReorderableListView.builder(
              itemCount: reorderableContacts.length,
              onReorderItem: (oldIndex, newIndex) {
                setState(() {
                  final contact = reorderableContacts.removeAt(oldIndex);
                  reorderableContacts.insert(newIndex, contact);
                });
              },
              itemBuilder: (context, index) {
                final contact = reorderableContacts[index];
                return ListTile(
                  key: ValueKey(contact),
                  title: Text(contact),
                  trailing: Button(
                    // Shows how a disabled button looks inside of an item
                    onPressed: contact == 'Collins' ? null : () {},
                    child: const Text('Call'),
                  ),
                  onPressed: () {},
                );
              },
            ),
          ),
        ),
        subtitle(content: const Text('Moving items between lists')),
        description(
          content: const Text(
            'Drag an item within a list to reorder it, or drop it in the other '
            'list to move it. Only the lists with the same group can exchange '
            'items. Each list can customize the label displayed when an item is '
            'dragged over it.',
          ),
        ),
        CodeSnippetCard(
          codeSnippet: '''
final lists = <Key, List<String>>{
  const ValueKey('contacts'): ['Adventure Works Cycles', ...],
  const ValueKey('favorites'): ['Best For You Organics Company', ...],
};

Row(
  children: [
    for (final MapEntry(key: listKey, value: items) in lists.entries)
      Expanded(
        child: ReorderableListView.builder(
          key: listKey,
          group: 'contacts',
          moveLabel: listKey == const ValueKey('favorites')
              ? const Text('Add to favorites')
              : null,
          itemCount: items.length,
          onReorderItem: (oldIndex, newIndex) {
            setState(() {
              items.insert(newIndex, items.removeAt(oldIndex));
            });
          },
          onItemReceived: (source, oldIndex, newIndex) {
            setState(() {
              items.insert(newIndex, lists[source]!.removeAt(oldIndex));
            });
          },
          itemBuilder: (context, index) {
            return ListTile(
              key: ValueKey(items[index]),
              title: Text(items[index]),
              onPressed: () {},
            );
          },
        ),
      ),
  ],
)''',
          child: SizedBox(
            height: 300,
            child: Row(
              spacing: 12,
              children: [
                for (final MapEntry(key: listKey, value: items)
                    in transferableContacts.entries)
                  Expanded(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: theme.resources.surfaceStrokeColorDefault,
                        ),
                      ),
                      child: ReorderableListView.builder(
                        key: listKey,
                        group: 'contacts',
                        moveLabel: listKey == const ValueKey('favorites')
                            ? const Text('Add to favorites')
                            : null,
                        itemCount: items.length,
                        onReorderItem: (oldIndex, newIndex) {
                          setState(() {
                            items.insert(newIndex, items.removeAt(oldIndex));
                          });
                        },
                        onItemReceived: (source, oldIndex, newIndex) {
                          setState(() {
                            items.insert(
                              newIndex,
                              transferableContacts[source]!.removeAt(oldIndex),
                            );
                          });
                        },
                        itemBuilder: (context, index) {
                          return ListTile(
                            key: ValueKey(items[index]),
                            title: Text(items[index]),
                            onPressed: () {},
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

const String _contactsList = '''
Kendall
Collins
Adatum Corporation
Henry
Ross
Adventure Works Cycles
Vance
DeLeon
Alpine Ski House
Victoria
Burke
Bellows College
Amber
Rodriguez
Best For You Organics Company
Amari
Rivera
Contoso, Ltd.
Jessie
Irwin
Contoso Pharmaceuticals
Quinn
Campbell
Contoso Suites
Olivia
Wilson
Consolidated Messenger
Ana
Bowman
Fabrikam, Inc.
Shawn
Hughes
Fabrikam Residences
Oscar
Ward
First Up Consultants
Madison
Butler
Fourth Coffee
Graham
Barnes
Graphic Design Institute
Anthony
Ivanov
Humongous Insurance
Michael
Peltier
Lamna Healthcare Company
Morgan
Connors
Liberty's Delightful Sinful Bakery & Cafe
Andre
Lawson
Lucerne Publishing
Preston
Morales
Margie's Travel
Briana
Hernandez
Nod Publishers
Nicole
Wagner
Northwind Traders
Mario
Rogers
Proseware, Inc.
Eugenia
Lopez
Relecloud
Nathan
Rigby
School of Fine Art
Ellis
Turner
Southridge Video
Miguel
Reyes
Tailspin Toys
Hayden
Cook
Tailwind Traders''';

List<String> contacts = _contactsList.split('\n');
