const int micPins[] = {A0, A1, A2, A3, A4, A5}; 
int baselines[6] = {0}; 

const int threshold = 80; 

void setup() {
  Serial.begin(9600);
 
  for(int i=0; i<6; i++) {
    long sum = 0;
    for(int j=0; j<100; j++) sum += analogRead(micPins[i]);
    baselines[i] = sum / 100; 
  }
}

void loop() {
  long micEnergy[6] = {0}; 
  unsigned long startMillis = millis();
  

  while (millis() - startMillis < 50) {
    for (int i = 0; i < 6; i++) {
      int val = analogRead(micPins[i]);
      micEnergy[i] += abs(val - baselines[i]); 
    }
  }

  long maxEnergy = 0;
  int MAX = -1;

  for (int i = 0; i < 6; i++) {
    if (micEnergy[i] > maxEnergy) {
      maxEnergy = micEnergy[i];
      MAX = i;
    }
  }


  if (maxEnergy > threshold) {
  
    Serial.println(MAX); 
  } else {

    Serial.println("-1");
  }
  
  delay(100); 
}