#include <stdio.h>
#include <stdlib.h>

// Node structure
typedef struct Node {
    int data;
    struct Node* next;
} Node;

// Circular list structure tracking the tail pointer (tail->next is the head)
typedef struct {
    Node* tail;
} CircularList;

// Initialize an empty circular list
void initList(CircularList* list) {
    list->tail = NULL;
}

// Helper to create a new node
Node* createNode(int data) {
    Node* newNode = (Node*)malloc(sizeof(Node));
    if (!newNode) {
        printf("Memory allocation failed.\n");
        exit(1);
    }
    newNode->data = data;
    newNode->next = NULL;
    return newNode;
}

// Insert at the front: O(1)
void insertFront(CircularList* list, int data) {
    Node* newNode = createNode(data);
    if (list->tail == NULL) {
        newNode->next = newNode;  // Points to itself
        list->tail = newNode;
    } else {
        newNode->next = list->tail->next;
        list->tail->next = newNode;
    }
}

// Insert at the rear: O(1)
void insertRear(CircularList* list, int data) {
    Node* newNode = createNode(data);
    if (list->tail == NULL) {
        newNode->next = newNode;  // Points to itself
        list->tail = newNode;
    } else {
        newNode->next = list->tail->next;
        list->tail->next = newNode;
        list->tail = newNode;
    }
}

// Delete from the front: O(1)
void deleteFront(CircularList* list) {
    if (list->tail == NULL) {
        printf("List is empty.\n");
        return;
    }
    Node* head = list->tail->next;
    if (head == list->tail) {
        // Only one node in the list
        free(head);
        list->tail = NULL;
    } else {
        list->tail->next = head->next;
        free(head);
    }
}

// Delete from the rear: O(n)
void deleteRear(CircularList* list) {
    if (list->tail == NULL) {
        printf("List is empty.\n");
        return;
    }
    Node* head = list->tail->next;
    if (head == list->tail) {
        // Only one node in the list
        free(head);
        list->tail = NULL;
        return;
    }
    // Traverse to the node right before tail
    Node* curr = head;
    while (curr->next != list->tail) {
        curr = curr->next;
    }
    curr->next = head;
    free(list->tail);
    list->tail = curr;
}

// Display all nodes in the circular list
void display(const CircularList* list) {
    if (list->tail == NULL) {
        printf("List is empty.\n");
        return;
    }
    Node* head = list->tail->next;
    Node* curr = head;
    do {
        printf("%d -> ", curr->data);
        curr = curr->next;
    } while (curr != head);
    printf("(head: %d)\n", head->data);
}

// Free all remaining nodes
void freeList(CircularList* list) {
    while (list->tail != NULL) {
        deleteFront(list);
    }
}

int main() {
    CircularList list;
    initList(&list);

    insertRear(&list, 10);
    insertRear(&list, 20);
    insertFront(&list, 5);
    insertRear(&list, 30);

    printf("List after insertions: ");
    display(&list);  // 5 -> 10 -> 20 -> 30 -> (head: 5)

    deleteFront(&list);
    deleteRear(&list);

    printf("List after deletions:  ");
    display(&list);  // 10 -> 20 -> (head: 10)

    freeList(&list);
    return 0;
}
