import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Problem 
{
	public static List<Integer> findNumbersWithCount(int[] listOfNumbers, int countOfOccurrenceThreshold) 
    {
		Map<Integer, Integer> freqMap = new HashMap<>();
		for(int num : listOfNumbers){
			freqMap.put(num, freqMap.getOrDefault(num, 0) + 1);
		}

		List<Integer> result = new ArrayList<>();
		for(Map.Entry<Integer, Integer> entry : freqMap.entrySet()){
			if(entry.getValue() >= countOfOccurrenceThreshold){
				result.add(entry.getKey());
			}
		}

		result.sort(Integer::compareTo);
		return result;
	}

	public static void main(String[] args) 
    {
		List<Integer> x = findNumbersWithCount(new int[] { 5, 4, 3, 2, 1, 5, 4, 3, 2, 5, 4, 3, 5, 4, 5 }, 2);
		System.out.println(x);
	}
}