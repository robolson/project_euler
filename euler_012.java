public class problem12 
{
	public static int triangleNumber, triangleCounter;

	public static int nextTriangleNumber() {
		triangleNumber += triangleCounter;
		triangleCounter++;
		return triangleNumber;
	}

	public static int countFactors(int x) {
		int total = 0;

		for(int i = 1; i < Math.sqrt((double) x); i++) {
			if (x % i == 0)	total++;
		}
		return total;
	}

	public static void main(String[] args) {
		long start = System.currentTimeMillis();
		final int GOAL = 500;
		triangleNumber = 0;
		triangleCounter = 1;

		int factorCount = 0;
		while (factorCount < GOAL) {
			factorCount = countFactors(nextTriangleNumber());
		}

		long stop = System.currentTimeMillis();
		System.out.println("Time: " + (stop-start)/100.0 + " seconds");
		System.out.println(triangleNumber);
	}

}
