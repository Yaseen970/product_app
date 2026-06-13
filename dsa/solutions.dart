

List<int> twoSum(List<int> nums, int target) {
  Map<int, int> seen = {};
  
  for (int i = 0; i < nums.length; i++) {
    int need = target - nums[i];
    
    if (seen.containsKey(need)) {
      return [seen[need]!, i];
    }
    
    seen[nums[i]] = i;
  }
  
  return []; 
}


int longestSubstring(String s) {
  Map<String, int> lastSeen = {};
  int maxLength = 0;
  int left = 0;

  for (int right = 0; right < s.length; right++) {
    String ch = s[right];

    if (lastSeen.containsKey(ch) && lastSeen[ch]! >= left) {
      left = lastSeen[ch]! + 1; 
    }

    lastSeen[ch] = right;
    
    int windowSize = right - left + 1;
    if (windowSize > maxLength) {
      maxLength = windowSize;
    }
  }

  return maxLength;
}

void main() {
  print(twoSum([2, 7, 11, 15], 9));  
  print(twoSum([3, 2, 4], 6));       

  print(longestSubstring("abcabcbb")); 
  print(longestSubstring("bbbbb"));    
}