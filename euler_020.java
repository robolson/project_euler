import java.math.BigInteger;

public class problem20
{
	public static void main(String[] args)
	{
		BigInteger fact = new BigInteger("1");
		final BigInteger limit = new BigInteger("100");
		for (BigInteger i = new BigInteger("2"); i.compareTo(limit) <= 0; i = i.add(BigInteger.ONE))
		{
			fact = fact.multiply(i);
		}
		
		String num = fact.toString();
		int sum = 0;
		for (int j = 0; j < num.length(); ++j)
		{
			char c = num.charAt(j);
			if (Character.isDigit(c))
				sum += Character.digit(c, 10);
		}
		System.out.println(sum);
	}
}