void setup() {
  size(400, 400);
}

void draw() {
  background(220); // Light gray background
  
  // Center the monster based on mouse position
  float x = mouseX;
  float y = mouseY;

  // 1. DRAW THE BODY
  fill(100, 200, 100); // Green color
  stroke(0);
  strokeWeight(3);
  // Using an ellipse for a squishy body
  ellipse(x, y, 150, 180); 

  // 2. DRAW THE EYE
  fill(255); // White of the eye
  ellipse(x, y - 20, 60, 60);
  
  // 3. DRAW THE PUPIL (Follows the mouse slightly)
  fill(0);
  float pupilX = map(mouseX, 0, width, x - 10, x + 10);
  float pupilY = map(mouseY, 0, height, y - 30, y - 10);
  ellipse(pupilX, pupilY, 20, 20);

  // 4. DRAW THE MOUTH
  noFill();
  strokeWeight(4);
  // An arc for a smile: arc(x, y, width, height, startAngle, stopAngle)
  arc(x, y + 40, 60, 40, 0, PI); 

  // 5. DRAW THE HORNS
  fill(100, 200, 100);
  triangle(x - 40, y - 75, x - 60, y - 110, x - 20, y - 85); // Left horn
  triangle(x + 40, y - 75, x + 60, y - 110, x + 20, y - 85); // Right horn
}
