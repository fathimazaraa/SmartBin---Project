class Dustbin {
  float x, y;
  float level = 0;
  float fillSpeed;
  int id;

  Dustbin(float x, float y, int id) {
    this.x = x; 
    this.y = y; 
    this.id = id;
    this.fillSpeed = random(0.02, 0.08); // Slow fill speed
  }

  void update() {
    if (level < 100) level += fillSpeed;
  }

  void display() {
    stroke(0); 
    strokeWeight(1); 
    rectMode(CENTER);
    fill(220);
    rect(x, y, 30, 45); 
    
    if (level < 50) fill(46, 204, 113);
    else if (level < 90) fill(241, 196, 15);
    else fill(231, 76, 60);
    
    float h = map(level, 0, 100, 0, 45);
    rect(x, y + (45-h)/2, 30, h);
    
    fill(0); 
    textSize(10); 
    textAlign(CENTER);
    text("B"+id, x, y+38);
  }
}
