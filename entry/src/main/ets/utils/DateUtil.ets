export function convertMillisecondsToTime(milliseconds: number): string {
    // 计算小时数：将总毫秒数除以 3600000（1小时=3600000毫秒）并取整
    const hours = Math.floor(milliseconds / 3600000);

    // 计算分钟数：取小时余下的毫秒数，除以 60000（1分钟=60000毫秒）并取整
    const minutes = Math.floor((milliseconds % 3600000) / 60000);

    // 计算秒数：取分钟余下的毫秒数，除以 1000（1秒=1000毫秒）并取整
    const seconds = Math.floor((milliseconds % 60000) / 1000);

    // 根据时间大小，格式化为合适的时分秒字符串
    if (hours > 0) {
      return `${hours}时${minutes}分${seconds}秒`;
    } else if (minutes > 0) {
      return `${minutes}分${seconds}秒`;
    } else {
      return `${seconds}秒`;
    }
  }