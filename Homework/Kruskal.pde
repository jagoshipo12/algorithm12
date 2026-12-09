
import java.util.ArrayList;

// 정점 개수
int n = 7;

// 간선 클래스
class Edge {
  int u, v;
  int weight;
  int index;

  Edge(int u, int v, int weight, int index) {
    this.u = u;
    this.v = v;
    this.weight = weight;
    this.index = index;
  }
}

// 간선 목록
Edge[] edges = {
  new Edge(0, 1, 7, 0),
  new Edge(0, 2, 5, 1),
  new Edge(1, 2, 9, 2),
  new Edge(1, 3, 8, 3),
  new Edge(1, 4, 7, 4),
  new Edge(2, 4, 6, 5),
  new Edge(2, 5, 7, 6),
  new Edge(3, 4, 5, 7),
  new Edge(3, 6, 9, 8),
  new Edge(4, 5, 8, 9),
  new Edge(4, 6, 7, 10),
  new Edge(5, 6, 6, 11)
};

// 정점 위치
float[] nodeX = {
  350, 180, 520, 100, 350, 600, 400
};

float[] nodeY = {
  100, 220, 220, 430, 430, 430, 570
};

// Union-Find
int[] parent = new int[n];
int[] rank = new int[n];

// MST 결과
boolean[] selected = new boolean[edges.length];

int totalWeight = 0;
int selectedCount = 0;

boolean computed = false;

// 화면 설정
void setup() {
  size(750, 750);
  resetGraph();
}

// 화면 출력
void draw() {
  background(245);

  // 제목
  fill(30);
  textAlign(CENTER);
  textSize(27);
  text("Kruskal's Algorithm - MST", width / 2, 45);

  textSize(16);
  fill(80);
  text("Press K : Run Kruskal    Press R : Reset",
       width / 2, 80);

  // 간선 출력
  drawEdges();

  // 정점 출력
  drawNodes();

  // 결과 출력
  fill(30);
  textSize(21);

  if (computed) {
    text("Minimum Spanning Tree", width / 2, 650);
    text("Total Weight : " + totalWeight,
         width / 2, 685);
    text("Selected Edges : " + selectedCount,
         width / 2, 720);
  } else {
    text("Press K to find MST", width / 2, 680);
  }
}

// 간선 그리기
void drawEdges() {

  for (int i = 0; i < edges.length; i++) {

    Edge e = edges[i];

    if (selected[i]) {
      stroke(30, 170, 90);
      strokeWeight(6);
    } else {
      stroke(170);
      strokeWeight(2);
    }

    line(nodeX[e.u], nodeY[e.u],
         nodeX[e.v], nodeY[e.v]);

    // 가중치 표시
    float mx = (nodeX[e.u] + nodeX[e.v]) / 2;
    float my = (nodeY[e.u] + nodeY[e.v]) / 2;

    noStroke();
    fill(245);
    ellipse(mx, my, 35, 27);

    fill(20);
    textAlign(CENTER);
    textSize(15);
    text(e.weight, mx, my + 5);
  }
}

// 정점 그리기
void drawNodes() {

  for (int i = 0; i < n; i++) {

    stroke(40);
    strokeWeight(2);
    fill(210, 225, 245);

    ellipse(nodeX[i], nodeY[i], 55, 55);

    fill(20);
    textAlign(CENTER);
    textSize(20);
    text(i, nodeX[i], nodeY[i] + 7);
  }
}

// Find 연산
int find(int x) {

  if (parent[x] != x) {
    parent[x] = find(parent[x]);
  }

  return parent[x];
}

// Union 연산
boolean union(int a, int b) {

  int rootA = find(a);
  int rootB = find(b);

  // 이미 같은 집합이면 사이클 발생
  if (rootA == rootB) {
    return false;
  }

  // Rank를 이용한 Union
  if (rank[rootA] < rank[rootB]) {
    parent[rootA] = rootB;
  }
  else if (rank[rootA] > rank[rootB]) {
    parent[rootB] = rootA;
  }
  else {
    parent[rootB] = rootA;
    rank[rootA]++;
  }

  return true;
}

// Kruskal 알고리즘
void kruskal() {

  // 초기화
  for (int i = 0; i < n; i++) {
    parent[i] = i;
    rank[i] = 0;
  }

  for (int i = 0; i < edges.length; i++) {
    selected[i] = false;
  }

  totalWeight = 0;
  selectedCount = 0;

  // 간선 복사
  ArrayList<Edge> sortedEdges = new ArrayList<Edge>();

  for (int i = 0; i < edges.length; i++) {
    sortedEdges.add(edges[i]);
  }

  // 가중치 오름차순 정렬
  for (int i = 0; i < sortedEdges.size() - 1; i++) {

    for (int j = 0; j < sortedEdges.size() - 1 - i; j++) {

      if (sortedEdges.get(j).weight >
          sortedEdges.get(j + 1).weight) {

        Edge temp = sortedEdges.get(j);

        sortedEdges.set(j, sortedEdges.get(j + 1));
        sortedEdges.set(j + 1, temp);
      }
    }
  }

  // 정렬된 간선 확인
  println("===== Kruskal's Algorithm =====");

  for (int i = 0; i < sortedEdges.size(); i++) {

    Edge e = sortedEdges.get(i);

    println(e.u + " - " + e.v +
            " : Weight = " + e.weight);
  }

  println("-------------------------------");

  // MST 생성
  for (int i = 0; i < sortedEdges.size(); i++) {

    Edge e = sortedEdges.get(i);

    // 두 정점이 다른 집합이면 간선 선택
    if (union(e.u, e.v)) {

      selected[e.index] = true;

      totalWeight += e.weight;
      selectedCount++;

      println("Selected: " + e.u + " - " + e.v +
              " Weight: " + e.weight);
    }
    else {
      println("Rejected: " + e.u + " - " + e.v);
    }

    // MST는 정점 개수 - 1개의 간선을 가짐
    if (selectedCount == n - 1) {
      break;
    }
  }

  println("-------------------------------");
  println("Minimum Spanning Tree Weight = " + totalWeight);

  computed = true;
}

// 초기화
void resetGraph() {

  for (int i = 0; i < n; i++) {
    parent[i] = i;
    rank[i] = 0;
  }

  for (int i = 0; i < edges.length; i++) {
    selected[i] = false;
  }

  totalWeight = 0;
  selectedCount = 0;

  computed = false;

  println("Graph Reset");
}

// 키보드 입력
void keyPressed() {

  if (key == 'k' || key == 'K') {
    resetGraph();
    kruskal();
  }

  if (key == 'r' || key == 'R') {
    resetGraph();
  }
}
