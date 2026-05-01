int totalBins = 6;
Dustbin[] bins = new Dustbin[totalBins];
Truck truck;

float mainRoadY;
float dumpX = 60, dumpY = 80; 

void setup() {
  size(900, 550);
  mainRoadY = height/2;
  
  // Initialize Truck
  truck = new Truck(dumpX, dumpY, mainRoadY);
  
  // Initialize Bins
  for (int i = 0; i < totalBins; i++) {
    float sideRoadLength = random(120, 180);
    float direction = (i % 2 == 0) ? 1 : -1; 
    bins[i] = new Dustbin(160 + i * 120, mainRoadY + (sideRoadLength * direction), i + 1);
  }
}

void draw() {
  background(230, 240, 245);
  
  drawTitle();
  drawRoads();
  drawDumpSite();
  
  int fullCount = 0;
  for (int i = 0; i < totalBins; i++) {
    bins[i].update();
    bins[i].display();
    if (bins[i].level >= 100) fullCount++;
  }
  
  // Truck Logic
  truck.update(bins);
  truck.display();
  
  drawDashboard(fullCount);
}

void drawTitle() {
  fill(20);
  textAlign(CENTER);
  textSize(24);
  text("SMARTBIN: Smart Waste Management at Crossroads", width/2, 35);
}

void drawRoads() {
  stroke(40); 
  strokeWeight(50);
  line(0, mainRoadY, width, mainRoadY); 
  
  strokeWeight(30);
  for (int i = 0; i < totalBins; i++) {
    line(bins[i].x, mainRoadY, bins[i].x, bins[i].y); 
  }
  line(dumpX, mainRoadY, dumpX, dumpY);

  stroke(255, 150);
  strokeWeight(2);
  for (int i = 0; i < width; i += 40) {
    line(i, mainRoadY, i + 20, mainRoadY);
  }
}

void drawDumpSite() {
  fill(80, 80, 90);
  rectMode(CENTER);
  rect(dumpX, dumpY, 90, 70, 5);
  fill(255);
  textSize(11);
  textAlign(CENTER);
  text("WASTE\nDISPOSAL\nCENTER", dumpX, dumpY - 5);
}

void drawDashboard(int fullCount) {
  fill(0);
  textAlign(LEFT);
  textSize(14);
  text("TRUCK CARGO: " + truck.cargo + " / " + truck.maxCapacity + " kg", 20, height - 70);
  text("TOTAL PROCESSED: " + truck.totalCollected + " kg", 20, height - 50);
  
  noFill(); stroke(0); rectMode(CORNER);
  rect(20, height - 35, 200, 15);
  float barWidth = map(truck.cargo, 0, truck.maxCapacity, 0, 200);
  fill(truck.cargo >= truck.maxCapacity ? color(231, 76, 60) : color(46, 204, 113));
  noStroke();
  rect(20, height - 35, barWidth, 15);
}
