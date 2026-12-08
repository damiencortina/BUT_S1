public class Exercice2 {

    static Double[] currentPosition = { 0.0, 0.0 };

    static Integer delay = 20;
    static Double speed = 0.1;

    public static void main(String[] args) {
        String gcode = """
                S0
                G0 1.0 1.0
                S1000
                G1 2.0 1.0
                G1 2.0 2.0
                G1 1.0 2.0
                G1 1.0 1.0
                S0
                G0 3.0 3.0
                S1000
                G1 13.0 3.0
                G1 13.0 13.0
                G1 3.0 13.0
                G1 3.0 3.0
                """;
        String[] instructions = gcode.split("[\n]");
        for (int i = 0; i < instructions.length; i++) {
            readInstruction(instructions[i]);
        }
        System.out.println("Tracé terminé");
    }

    public static void readInstruction(String instruction) {
        System.out.println(instruction);
        String[] instructionParts = instruction.split(" ");
        StdDraw.enableDoubleBuffering();
        switch (instructionParts[0]) {
            case "S0":
                StdDraw.setPenRadius(0.002);
                break;
            case "S1000":
                StdDraw.setPenRadius(0.005);
                break;
            case "G0":
                StdDraw.setPenColor(StdDraw.YELLOW);
                drawAndUpdatePosition(Double.valueOf(instructionParts[1]), Double.valueOf(instructionParts[2]));
                break;
            case "G1":
                StdDraw.setPenColor(StdDraw.BLACK);
                drawAndUpdatePosition(Double.valueOf(instructionParts[1]), Double.valueOf(instructionParts[2]));
                break;
            default:
                System.out.println("Pas compris : " + instruction);
        }
    }

    public static void drawAndUpdatePositionOld(Double x, Double y) {
        System.out.println("== Nouvelle Forme ==");
        Double coeffX = (x - currentPosition[0]) / Math.abs(x - currentPosition[0]);
        Double coeffY = (y - currentPosition[1]) / Math.abs(y - currentPosition[1]);
        System.out.println("coeffX : " + coeffX + "(" + x + " " + currentPosition[0] + ")");
        System.out.println("coeffY : " + coeffY + "(" + y + " " + currentPosition[1] + ")");
    }

    public static void drawAndUpdatePosition(Double x, Double y) {
        System.out.println("== Nouvelle Forme ==");
        Integer coeffX = (int) ((x - currentPosition[0]) / (int) Math.abs(x - currentPosition[0]));
        Integer coeffY = (int) ((y - currentPosition[1]) / (int) Math.abs(y - currentPosition[1]));
        System.out.println("coeffX : " + coeffX + "(" + x + " " + currentPosition[0] + ")");
        System.out.println("coeffY : " + coeffY + "(" + y + " " + currentPosition[1] + ")");
        Boolean xOkay = false;
        Boolean yOkay = false;
        while (!xOkay && !yOkay) { // Pas sur que ca depasse pas
            Double distanceX = Math.abs(x - currentPosition[0]);
            Double distanceY = Math.abs(y - currentPosition[1]);
            Double oldCurrentPositionX = currentPosition[0];
            Double oldCurrentPositionY = currentPosition[1];
            // Si la distance restant à parcourir en X est inférieur à la vitesse, on
            // incrémente de la distance restante
            System.out.println(distanceX);
            System.out.println(speed*coeffX);
            if (distanceX < Math.abs(speed * coeffX)) {
                currentPosition[0] = x;
                xOkay = true;
            } else { // Sinon on incrémente de la vitesse
                currentPosition[0] += (speed * coeffX);
            }
            // Si la distance restant à parcourir en Y est inférieur à la vitesse, on
            // incrémente de la distance restante
            if (distanceY < Math.abs(speed * coeffY)) {
                currentPosition[1] = y;
                yOkay = true;
            } else { // Sinon on incrémente de la vitesse
                currentPosition[1] += (speed * coeffY);
            }
            //System.out.println(currentPosition[0]);
            //System.out.println(x);
            //System.out.println(currentPosition[1]);
            //System.out.println(y);
            //System.out.println(!(currentPosition[0] == x) && !(currentPosition[1] == y));
            StdDraw.line(
                    convertCoordinate(oldCurrentPositionX),
                    convertCoordinate(oldCurrentPositionY),
                    convertCoordinate(currentPosition[0]),
                    convertCoordinate(currentPosition[1]));
            StdDraw.show();
            StdDraw.pause(delay);
        }
    }

    public static Double convertCoordinate(Double value) {
        return value / 40.0;
    }
}
