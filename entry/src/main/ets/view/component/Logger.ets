import { hilog } from '@kit.PerformanceAnalysisKit';

const LOGGER_PREFIX: string = 'File_Management';

class Logger {
  private domain: number;
  private prefix: string;
  // format indicates the log format string.
  private format: string = '%{public}s, %{public}s';

  /**
   * 构造函数
   * @param prefix - 日志前缀
   * @param domain - 日志分类域，默认为 0xFF00
   */
  constructor(prefix: string, domain: number = 0xFF00) {
    this.prefix = prefix;
    this.domain = domain;
  }

  /**
   * 打印 debug 级别日志
   * @param args - 可变参数，用于填充日志内容
   */
  debug(...args: string[]): void {
    hilog.debug(this.domain, this.prefix, this.format, ...args);
  }

  /**
   * 打印 info 级别日志
   * @param args - 可变参数，用于填充日志内容
   */
  info(...args: string[]): void {
    hilog.info(this.domain, this.prefix, this.format, ...args);
  }

  /**
   * 打印 warn 级别日志
   * @param args - 可变参数，用于填充日志内容
   */
  warn(...args: string[]): void {
    hilog.warn(this.domain, this.prefix, this.format, ...args);
  }

  /**
   * 打印 error 级别日志
   * @param args - 可变参数，用于填充日志内容
   */
  error(...args: string[]): void {
    hilog.error(this.domain, this.prefix, this.format, ...args);
  }
}

// 导出默认的 Logger 实例
export default new Logger(LOGGER_PREFIX, 0xFF02);
