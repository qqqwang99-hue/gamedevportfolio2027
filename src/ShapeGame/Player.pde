

class Player  {
  int x, y, score, size;
  PImage sprite;

  Player(PImage pic) {
    x = int(random(30,150));
    y = int(random(30,150));
    size = int(random(50,100));
    score = 0;
    sprite = pic;
    

  }
  void display() {
    imageMode(CENTER);
    image(sprite, x, y, size, size);
  }

  void letters() {
    //player movement
    if (key == 'w' || key == 'W') {
      y-=25;
      if (y<0) {
        y=height;
      }
    } else if (key == 's' || key == 'S') {
      y +=25;
      if (y>height) {
        y= 0;
      }
    } else if (key == 'a' || key == 'A') {
      x -= 25;
      if (x<0) {
        x=width;
      }
    } else if (key=='d' || key =='D') {
      x += 25;
      if (x>width) {
        x = 0;
      }
    }
  }
  void arrows() {
    if (key==CODED) {
      if (keyCode == UP) {
        y-=25;
        if (y<0) {
          y=height;
        }
      } else if (keyCode == DOWN) {
        y +=25;
        if (x>width) {
          y= 0;
        }
      } else if (keyCode == LEFT) {
        x -= 25;
        if (x<0) {
          x=width;
        }
      } else if (keyCode == RIGHT) {
        x += 25;
        if (x>width) {
          x = 0;
        }
      }
    }
  }
}
