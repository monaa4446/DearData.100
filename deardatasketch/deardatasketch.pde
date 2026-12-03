Table table;
int[] shapes;// will remember each drink's shape number
color[] cols; //which colour each
color[] palette = { #A21414, #A1D8F5, #F293DA, #D09DF0, #FFF096};


void setup() {
  size(1000, 600);
  //reads csv and puts it in table box
  table = loadTable("Drinkss.csv", "header");
  
  shapes = new int[table.getRowCount()];// one slot per drink
  cols = new color[table.getRowCount()];
  for (int n = 0; n < shapes.length; n++) {
    shapes[n] = int(random(5));//0-4
    cols[n] = palette[int(random(palette.length))]; //random colour
  }
}
void draw() { 
  background(245, 238, 220); //cream background
  String hoverText = "";
  
  int i = 0; // i is a counter which starts at 0
  for (TableRow row : table.rows()) { // is a loop, for every row does everything in curly brackets
    float x = 50 + (i % 15) * 65;
    float y = 60 +(i / 15) * 65; 
    // these 2 lines decide where circle goes
    float s = getSize(row.getString("Size"));// reads word in size collumn
    float drawSize = s;
    
    //is the mouse on thsi drink?
    if (dist(mouseX, mouseY, X, Y) < s / 2) {
      drawSize = s * 1.2;
      hoverText = "Date; " + row.getString("Date");
      String flavour = row.getString("Flavour");
      if (hasFlavour(flavour)){
        hoverText = hoverText + "\nFlavour" + flavour;
      }
    }
    
    pushMatrix();//bookmark in where drink was
    translate(x,y); //locates drinks spot in middle of the spot
    scale(drawSize / 50.0);
    noStroke();//no outlines
    
    int shapeNumber = shapes[i];
    if (shapeNumber == 0) {
      drawDaisy(cols[i]);
    }
      
    if (shapeNumber == 1) {
      drawTulip(cols[i]);
    }
   if (shapeNumber == 2) {
      drawBlossom(cols[i]);
   }
    if (shapeNumber == 3) {
      drawLeaf();
    }
    if (shapeNumber == 4) {
      drawButterfly(cols[i]);
    }
    
    popMatrix();//keeps shapes bookmarked
    i = i + 1;//adds 1 to the counter
  }
  if(!hoverText.equals("")){
    drawTooltip(hoverText);
  }
}
float getSize(String sizeWord) { // this is a method that returns a value, word goes in number comes out, string so includes letters
  String word = sizeWord.trim().toLowerCase();// needs a number to work on first, then removes spaces and cleans any spelling mistakes 
  
  //each if asks if word is small medium or large and return hands back matching number of pixels wide and tall 
  if (word.equals("small")){
    return 25;
  }
  
  if (word.equals("medium")){
    return 40;
  }

  
  if (word.equals("large")){
    return 60;
  }
  
  return 30;// backup incase anything unexpected
}

boolean hasFlavour(String flavour) {
  if (flavour == null) {
    return false;
  }
  String f = flavour.trim().toLowerCase();
  if (f.equals("") || f.equals("n/a")) {
    return false;
  }
  return true;
}
void drawTooltip(String message){
  String[] lines = split(message, '\n');
  float boxW = 190;
  float boxH = 16 + lines.length * 18;
  float boxX = constrain(mouseX + 15, 0, width - boxW - 5);
  float boxY = constrain(mouseY + 15, 0, height - boxH - 5);
  
  noStroke();
  fill(60,90,60,230);
  rect(boxX, boxY, boxW, boxH, 8);
  
  
  fill(255);
  textAlign(LEFT, TOP);
  textSize(13);
  text(message, boxX + 10, boxY + 8);
}
  
  
  // Garden shapes//
  void drawDaisy(color c) {
    fill(c);
    for(int p = 0; p < 8; p++){ // repeats everything inside the loop 6 times for 6 petals
      rotate(TAU / 8);//rotates it so each petal faces a different way,TAU means 360 degrees
      ellipse(0, 13, 10, 22); //one thin petal
    }
    fill(255,220,90);
    ellipse(0, 0, 16, 16); //yellow middle
  }
  
  void drawTulip(color c){
    fill(80,170, 90);
    rect(-2, 6, 4, 19); //stem
    ellipse(8, 16, 14, 6); //little leaf on the stem
    
    fill(c);
    ellipse(-8,-4,14,26); //left petal(behind)
    ellipse(8,-4,14,26);  //right petal(behind)
    ellipse(0,-6,15,30);  //middle petal(in front)
  }
  void drawBlossom(color c){
    fill(c);
    for (int p = 0;p < 5; p++){
      rotate(TAU / 5);
      ellipse(0, 11, 18, 18); // one round petal
    }
    fill(255, 200, 80);
    ellipse(0,0,12,12); //middle
  }
  
  void drawLeaf(){
    rotate(PI /6); //tilt it bit so looks naturtal, PI means 180 degrees
    fill(90, 170, 90);
    beginShape();
    vertex(0, -25);// top tip
    bezierVertex(22, -10, 22, 10, 0 , 25);// curve down the right side
    bezierVertex(-22, 10, -22, -10, 0, -25);//curver back up the left side 
    endShape();
    
    stroke (60, 130, 70);
    strokeWeight(1.5);
    line(0, -20, 0, 22);//middle vein
    line(0, 4, 8, -4);//side veins
    line(0, 4, -8, -4);
    noStroke();
  }
  
  void drawButterfly(color c){
    
    //top wings (tilted outwards)
    pushMatrix();
    translate(-10, -8);
    rotate(-PI / 5);
    ellipse(0,0,22,32);
    popMatrix();
    
    pushMatrix();
    translate(10, -8);
    rotate(PI / 5);
    ellipse(0,0,22,32);
    popMatrix();
    
    //bottom wings (smaller)
    pushMatrix();
    translate(-8,10);
    rotate(PI/6);
    ellipse(0,0,16,22);
    popMatrix();
    
    pushMatrix();
    translate(8, 10);
    rotate(-PI /6);
    ellipse(0, 0, 16, 22);
    popMatrix();
    
    
    //white spots on the wings 
    fill(255, 255, 255, 190);
    ellipse(-14, -12, 7, 7);
    ellipse(14, -12, 7, 7);
    ellipse(-9, 12, 5, 5 );
    ellipse(9, 12, 5, 5);
    
    //body and antennae
    fill(70,50,60);
    ellipse(0,0,6,34);
    stroke(70, 50, 60);
    strokeWeight(1.5);
    line(0, -16, -6, -25);
    line(0, -16, 6, -25);
    noStroke();
  }
    
