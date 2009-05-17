public class euler_009
{
	public static void main(String[] args)
	{
		boolean success = false;
		for(int a = 1; a <= 1000; a++)
		{
			for(int b = 1; b <= 1000; b++)
			{
				int c = 1000 - (a+b);
				if (Math.pow((double)a, 2.0) + Math.pow((double)b, 2.0) == Math.pow((double)c, 2.0))
				{
					System.out.println(a + " * " + b + " * " + c + " = " + (a*b*c));
					return;
				}
			}
		}
	}
}