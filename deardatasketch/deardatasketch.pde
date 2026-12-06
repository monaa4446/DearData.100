Table table;
ArrayList<Drink> drinks = new ArrayList<Drink>(); //a list of drink objects
color[] palette = { #D99A9A, #B87567 ,#D9B66F, #A8B9C5, #C58B70, #A8B59A };


void setup() {
  size(1000, 600);
  table = loadTable("Drinkss.csv", "header");  //reads csv and puts it in table box

  int  i = 0; // i is a counter which starts at 0
  for (TableRow row : table.rows()){ // is a loop, for every row does everything in curly brackets
    float s = getSize(row.getString("Size"));
    PVector spot = findSpot(s);
    float x = spot.x;
    float y = spot.y;
    int shape = int(random(5));
    color c = palette[int(random(palette.length))];
    
    //make one Drink object and put it in the list
    drinks.add(new Drink(x, y, s, shape, c, row.getString("Date"), row.getString("Flavour"), row.getString("Drink")));
    i = i + 1;
  }
}
   
    void draw() { 
     background(245, 238, 220); //cream background
     
     //find which drink the mouse is over (if any)
     Drink hovered = null;
     for (Drink d : drinks){
       if (d. isHovered()){
         hovered = d;
       }
     }
     
     // ask every drink to draw itself
     for (Drink d : drinks) {
       d.display(d == hovered);
     }
     
     //tooltip last, so sits on top
     if (hovered !=null) {
       drawTooltip(hovered.getInfo());
     }
    }
    
    //drink class
    class Drink{
      float x, y, size;
      int shape;
      color col;//fill colour , random from palette
      color outline;//outline color from flavours
      boolean flavoured; //true only if drink flavour
      String date, flavour, name;
     
    
      
      //the constructor, runs when i write new drink
      Drink(float x, float y, float size, int shape, color col, String date, String flavour, String name){
        this.x = x;
        this.y = y;
        this.size = size;
        this.shape = shape;
        this.date = date;
        this.col = col;
        this.flavour = flavour;       
        this.name = name;
        
        //flavoured=has a flavour that isn't N/A
        this.flavoured = !flavour.trim().equals("N/A");
        if (flavoured) {
          this.outline =getOutlineColour();
        }
        
        
      }
      
      //is the mouse on me?
      boolean isHovered() {
        return dist(mouseX, mouseY, x, y) < size / 2;
      } 
      //the text for hover box
      String getInfo(){
        String info =  name + "\nDate: " + date;
        if (hasFlavour(flavour)){
          info = info + "\nFlavour:" + flavour;
        }
        return info;
      }      
      
      //work out my outline colour from  my flavour
      color getOutlineColour(){
        String f = flavour.toLowerCase();
        
        //assigning outline colours to the flavours
        if (f.contains("Lemon")) return color(227,224,140); //yellow
        if (f.contains("Salted Caramel")) return color(198,142,80); //brown
        if (f.contains("Summer Fruits")) return color(198,83,120); //berry pink
        if (f.contains("Mango")) return color(255,179,71); //orange/yellow
        if (f.contains("Tropical")) return color(53,183,164); //teal/turquoise
        if (f.contains("Apple and Blackcurrant")) return color(112,75,130); //purple
        if (f.contains("Strawberry")) return color(201,0,22); //red
        if (f.contains("White Chocolate")) return color(217,189,150); //beige/cream
        if (f.contains("Peach")) return color(244,165,130); //coral/orange
        if (f.contains("Guava")) return color(217,130,145); //rosy-pink
        if (f.contains("White peach")) return color(232,201,168); //cream/peach
        if (f.contains("Apple")) return color(141,187,85); //green
        if (f.contains("Passion Fruit")) return color(217,107,50); //burnt orange
        if (f.contains("Mango and Coconut")) return color(233,162,59); //golden orange
        if (f.contains("Forest Fruits")) return color(150,61,77); //red/raspberry
        if (f.contains("Multifruit")) return color(102,134,181); //dusty blue
        if (f.contains("Lychee")) return color(244,182,194); //baby pink
        if (f.contains("Vanilla")) return color(216,197,163); //creamybeige
        
        return color(120); //flavour not in my list:grey outline
      }

        
      
      //draw myself
      void display (boolean hovered) {
        float drawSize = size;
        if (hovered) {
        }
        
       pushMatrix();//bookmark in where drink was
       pushStyle();//stops colours from leaking into next drink
       translate(x,y); //locates drinks spot in middle of the spot
       scale(drawSize / 50.0);
       
       noStroke();
       if (flavoured){
         stroke(outline);
         strokeWeight(4);
       }
       
       
        if (shape == 0) {
          drawDaisy(col);
        }
        if (shape == 1) {
          drawTulip(col);
        }
        if (shape == 2) {
          drawBlossom(col);
        }
        if (shape == 3) {
          drawLeaf(
          );
        }
        if (shape == 4) {
          drawButterfly(col);
        }
        popMatrix(); //;keeps shapes boookmarked
      }
    }
       
float getSize(String sizeWord) { // this is a method that returns a value, word goes in number comes out, string so includes letters
  String word = sizeWord.trim().toLowerCase();// needs a number to work on first, then removes spaces and cleans any spelling mistakes 
  
  //each if asks if word is small medium or large and return hands back matching number of pixels wide and tall 
  if (word.equals("small")){
    return 30;
  }
  
  if (word.equals("medium")){
    return 45;
  }

  
  if (word.equals("large")){
    return 65;
  }
  
  return 35;// backup incase anything unexpected
}

PVector findSpot(float s) {
  float x = 0;
  float y = 0;
  
  for (int tries = 0; tries < 1000; tries++) {
    x = random(40, width - 40);
    y = random(40, height - 40);
    boolean free = true;
    for(Drink d : drinks) {
      //too close if distance is less than 2 radii plus small gap
      if(dist(x, y, d.x, d.y) < (s + d.size) / 2 + 4) {
        free = false;
      }
    }
    if (free) {
      return new  PVector(x, y); // found clear spot
    }
  }
  
  return new PVector(x, y);// gave up after 1000 tries, use the last one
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
    fill(141,153, 117);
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
    
