Table table;//empty box which fills up from loadTable
ArrayList<Drink> drinks = new ArrayList<Drink>(); //a list of drink objects, starts empty loop adds to it, one drink object per row
color[] palette = { #D99A9A, #B87567 ,#D9B66F, #A8B9C5, #C58B70, #A8B59A };//list of 6 colours(hex codes) for shapes


void setup() { //runs once when you press run
  size(1000, 600);//window- 1000pixels wide , 600 tall
  table = loadTable("Drinkss.csv", "header");  //reads csv and puts it in table box, header is thr firts row in collum name

  for (TableRow row : table.rows()){ // is a loop, for every row does everything in curly brackets
    float s = getSize(row.getString("Size"));//reads row Size word and turns into pixels
    PVector spot = findSpot(s);//finds random spot that doesnt overlap other drinks, PVector is a holder for an x and y together
    float x = spot.x;//take x out of spot
    float y = spot.y;//take y out of spot
    int shape = int(random(5));// random number 0-4 picks the shape
    color c = palette[int(random(palette.length))];//picks random colour from colour palette
    
    //make one Drink object and add it in the list
    drinks.add(new Drink(x, y, s, shape, c, row.getString("Date"), row.getString("Flavour"), row.getString("Drink")));
    
  }
}
   
    void draw() { //runs again and again (60 times each second)
     background(245, 238, 220); //cream background
     
     //find which drink the mouse is over (if any)
     Drink hovered = null;//noo drink yet
     for (Drink d : drinks){//goes through every drink in list, one at a time
       if (d. isHovered()){//asks drink 'is mouse on you?'
         hovered = d;//if yes, remembers it
       }
     }
     
     // ask every drink to draw itself
     for (Drink d : drinks) {//go through drinks again
       d.display();//each drink draws itself
     }
     
     //tooltip last, so sits on top
     if (hovered !=null) {//only if mouse is on a drink
       drawTooltip(hovered.getInfo());//get that drinks text and draw info box
     }
    }
    
    //drink class
    class Drink{//blueprint for one drink
      float x, y, size;//where it is and how big
      int shape;//what shape it is (from 0-4)
      color col;//fill colour , random from palette
      String date, flavour, name;//text details from csv
     
    
      
      //the constructor, runs when i write new drink
      Drink(float x, float y, float size, int shape, color col, String date, String flavour, String name){
        this.x = x;//copy incomimg x into drinks own x box
        this.y = y;//y position, from findSpot() in setup()
        this.size = size;//how big it is, from getSize() small medium large
        this.shape = shape;//random number from 0-4 that decides shape
        this.date = date;//date of date column of csv
        this.col = col; //fill colour, random from paletter
        this.flavour = flavour;//flavour from flavour collumn  
        this.name = name;//drink from drink collumn
        
        
      }
      
      //is the mouse on me?
      boolean isHovered() {//gives true or false
        return dist(mouseX, mouseY, x, y) < size / 2;//true if mouse is closer to centre than radius
      } 
      //the text for hover box
      String getInfo(){//gives back piece of text
        String info =  name + "\nDate: " + date;//start with name, then new line then date
        if (hasFlavour(flavour)){//only if it has have a real flavour
          info = info + "\nFlavour:" + flavour;//add new line with flavour
        }
        return info;//give finished text back
      }  
     
           
      //draw myself
      void display () {
        float drawSize = size;// size of shape it will draw
      
        
       
       pushMatrix() ;//bookmark in where drink was
       translate(x,y); //locates drinks spot in middle of the spot
       scale(drawSize / 50.0);//resizes drawing: my shapes are designed at 50 pixels
       noStroke();//no outlines
      
       
       
        if (shape == 0) {//checks shape number
          drawDaisy(col); //0 = daisy, drawn in colour
        }
        if (shape == 1) {
          drawTulip(col);// 1 = tulip
        }
        if (shape == 2) {
          drawBlossom(col);// 2= blosssom
        }
        if (shape == 3) {
          drawLeaf();//3= leaf ( has own green colour )
        }
        if (shape == 4) {
          drawButterfly(col); //4 = butterfly
        }
        popMatrix(); //;keeps shapes boookmarked so next drink isn't affected
      }
    }
       
float getSize(String sizeWord) { // this is a method that returns a value, word goes in number of pixels comes out, string so includes letters
  String word = sizeWord.trim().toLowerCase();// needs a number to work on first, then removes spaces and cleans any spelling mistakes 
  
  //each if asks if word is small medium or large and return hands back matching number of pixels wide and tall 
  if (word.equals("small")){
    return 30;//small drink = 30 pixels
  }
  
  if (word.equals("medium")){
    return 45;//medium drink = 45 pixels
  }

  
  if (word.equals("large")){
    return 65;//large drink= 65 pixels
  }
  
  return 35;// backup incase word is  anything unexpected
}

PVector findSpot(float s) {//gives back a position(x and y together); sis size of drink being placed
  float x = 0;//boxes to hold position 
  float y = 0;
  
  for (int tries = 0; tries < 1000; tries++) {//try up to 1000 random spots
    x = random(40, width - 40);//random x, kept 40  pixels away from left and right edges
    y = random(40, height - 40);//random y, kept 40 pixels away from the top and bottom edges
    boolean free = true;//assume this spot is clear until proven otherwise
    for(Drink d : drinks) {//check against every drink already placed
      //too close if distance is less than 2 radii plus small gap
      if(dist(x, y, d.x, d.y) < (s + d.size) / 2 + 4) {
        free = false;//will touch or overlap, so spot isn't free
      }
    }
    if (free) {// if no drink was too close
      return new  PVector(x, y); // found clear spot so hand it back
    }
  }
  
  return new PVector(x, y);// gave up after 1000 tries, use the last one
}
      
    
boolean hasFlavour(String flavour) {// gives back true or false, does this drink have a real flavour
  if (flavour == null) {//no text at all
    return false; //so no flavour return stops the method here
  }
  String f = flavour.trim().toLowerCase();//clean it: remove stray spaces and make it lower case, so "N/A" and "n/a"
  if (f.equals("") || f.equals("n/a")) {//empty text, or N/A (|| means :"or")
    return false;//no flavour
  }
  return true;//anything else is a real flavour 
}
void drawTooltip(String message){//draws info box: message is text shown in box
  String[] lines = split(message, '\n');//new line for 3 lines of text
  float boxW = 185;//width in pixels
  float boxH = 10 + lines.length * 18;//height 18 pixels for each line of text plus 10 for padding
  float boxX = constrain(mouseX + 15, 0, width - boxW - 5);//x of the box, 15 right of mouse kept inside window
  float boxY = constrain(mouseY + 15, 0, height - boxH - 5);//y of the box, 15 below the mouse, kept inside the window
  
  noStroke();//no outline on box
  fill(60,90,60,230);//dark green, slightly see-through
  rect(boxX, boxY, boxW, boxH, 8);//draws box, 8= how round the corners are
  
  
  fill(255); //white for text
  textAlign(LEFT, TOP);//text starts from topleft corner
  textSize(13);//letter size
  text(message, boxX + 10, boxY + 8);//write message inside box
}
  
  
  // Garden shapes//
  void drawDaisy(color c) {//draws daisy around (0,0), c is colour  passed in
    fill(c);//petals are filled with the colour that was passed in
    for(int p = 0; p < 8; p++){ // repeats everything inside the loop 6 times for 6 petals
      rotate(TAU / 8);//rotates it so each petal faces a different way,TAU means 360 degrees
      ellipse(0, 13, 10, 22); //one thin petal
    }
    fill(255,220,90);//yellow colour
    ellipse(0, 0, 16, 16); //yellow middle, drawn last so covers where petals meet
  }
  
  void drawTulip(color c){
    fill(141,153, 117);//sage green for stem and leaf
    rect(-2, 6, 4, 19); //stem, thin rectangle, top left corner is at -2, 6, 4 wide and 19 tall
    ellipse(8, 16, 14, 6); //leaf on stem
    
    //front petal: an oval with a pointed tip on top
    fill(c);//switch to petal colour passed in
    ellipse(-8, -4, 14, 26);// left petal behind
    ellipse(8, -4, 14, 26);//right petal behind
    ellipse(0,-6,15,30);//midlle petal (in front)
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
    fill(141, 153, 117);
    beginShape();
    vertex(0, -25);// top tip
    bezierVertex(22, -10, 22, 10, 0 , 25);// curve down the right side
    bezierVertex(-22, 10, -22, -10, 0, -25);//curver back up the left side 
    endShape();
    
    stroke (91, 105, 69);
    strokeWeight(1.5);
    line(0, -20, 0, 22);//middle vein
    line(0, 4, 8, -4);//side veins
    line(0, 4, -8, -4);
    noStroke();
  }
  
  void drawButterfly(color c){
    fill(c);
    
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
    
