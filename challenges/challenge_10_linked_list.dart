// generic linked list built from scratch

class Node<T> {
  T value;
  Node<T>? next; // ? because the last node points to null
  Node(this.value);
}

class LinkedList<T> {
  Node<T>? head; // null when list is empty
  int length = 0;

  // adds to the end of the list
  void append(T value) {
    Node<T> newNode = Node(value);
    length++;

    // if list is empty, new node becomes the head
    if (head == null) {
      head = newNode;
      return;
    }

    // walk to the last node
    Node<T> current = head!;
    while (current.next != null) {
      current = current.next!;
    }
    current.next = newNode;
  }

  // adds to the beginning
  void prepend(T value) {
    Node<T> newNode = Node(value);
    // point new node to old head, then make it the new head
    newNode.next = head;
    head = newNode;
    length++;
  }

  void insertAt(int index, T value) {
    if (index < 0 || index > length) {
      print("index out of bounds");
      return;
    }

    if (index == 0) {
      prepend(value);
      return;
    }

    Node<T> newNode = Node(value);
    // walk to the node BEFORE where we want to insert
    Node<T> current = head!;

    for (int i = 0; i < index - 1; i++) {
      current = current.next!;
    }

    // order matters here! point new node forward first, then link it in
    newNode.next = current.next;
    current.next = newNode;
    length++;
  }

  void removeAt(int index) {
    if (index < 0 || index >= length) {
      print("index out of bounds");
      return;
    }

    // removing head is a special case
    if (index == 0) {
      head = head!.next;
      length--;
      return;
    }

    // walk to the node before the one we want to remove
    Node<T> current = head!;
    for (int i = 0; i < index - 1; i++) {
      current = current.next!;
    }

    // skip over the node we're removing
    current.next = current.next!.next;
    length--;
  }

  // returns index of value, or -1 if not found
  int find(T value) {
    Node<T>? current = head;
    int index = 0;

    while (current != null) {
      if (current.value == value) return index;
      current = current.next;
      index++;
    }

    return -1;
  }

  // converts linked list to a regular dart list
  List<T> toList() {
    List<T> result = [];
    Node<T>? current = head;

    while (current != null) {
      result.add(current.value);
      current = current.next;
    }

    return result;
  }

  @override
  String toString() => toList().toString();
}

void main() {
  LinkedList<int> list = LinkedList();

  list.append(1);
  list.append(2);
  list.append(3);
  print("after append 1,2,3: $list");

  list.prepend(0);
  print("after prepend 0: $list");

  list.insertAt(2, 99);
  print("after insertAt(2, 99): $list");

  list.removeAt(2);
  print("after removeAt(2): $list");

  print("find 2: ${list.find(2)}");
  print("find 99: ${list.find(99)}");

  print("length: ${list.length}");
  print("toList: ${list.toList()}");

  // testing edge cases - should print error messages
  list.removeAt(100);
  list.insertAt(-1, 5);
}
