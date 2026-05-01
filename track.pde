class Truck {
  float x, y, mainRoadY;
  float speed = 3.5;
  int cargo = 0;
  int maxCapacity = 1000;
  int totalCollected = 0;
  int targetBinIndex = -1;
  float dumpX, dumpY;

  Truck(float dx, float dy, float mry) {
    this.x = dx;
    this.y = dy;
    this.dumpX = dx;
    this.dumpY = dy;
    this.mainRoadY = mry;
  }

  void update(Dustbin[] bins) {
    if (cargo >= maxCapacity) {
      targetBinIndex = -2; // State for "Going to Dump"
      move(dumpX, dumpY, bins);
    } else {
      if (targetBinIndex < 0) {
        targetBinIndex = findNearestFullBin(bins);
      }
      if (targetBinIndex >= 0) {
        move(bins[targetBinIndex].x, bins[targetBinIndex].y, bins);
      }
    }
  }

  void move(float destX, float destY, Dustbin[] bins) {
    if (abs(y - mainRoadY) > 2 && abs(x - destX) > 2) {
      y += (y < mainRoadY) ? speed : -speed;
    } else if (abs(x - destX) > 2) {
      x += (x < destX) ? speed : -speed;
    } else if (abs(y - destY) > 2) {
      y += (y < destY) ? speed : -speed;
    } else {
      handleArrival(bins);
    }
  }

  void handleArrival(Dustbin[] bins) {
    if (targetBinIndex == -2) {
      totalCollected += cargo;
      cargo = 0;
      targetBinIndex = -1;
    } else if (targetBinIndex >= 0) {
      bins[targetBinIndex].level = 0;
      cargo += 100;
      targetBinIndex = -1;
    }
  }

  int findNearestFullBin(Dustbin[] bins) {
    float nearestDistance = 999999;
    int nearestIndex = -1;
    for (int i = 0; i < bins.length; i++) {
      if (bins[i].level >= 100) {
        float d = dist(x, y, bins[i].x, bins[i].y);
        if (d < nearestDistance) {
          nearestDistance = d;
          nearestIndex = i;
        }
      }
    }
    return nearestIndex;
  }

  void display() {
    pushMatrix();
    translate(x, y);
    rectMode(CENTER);
    fill(cargo >= maxCapacity ? color(231, 76, 60) : color(52, 152, 219));
    noStroke();
    rect(0, 0, 50, 25, 5);
    fill(255, 200); 
    rect(15, 0, 10, 20, 2);
    fill(0); 
    ellipse(-15, 12, 10, 10);
    ellipse(15, 12, 10, 10);
    popMatrix();
  }
}
