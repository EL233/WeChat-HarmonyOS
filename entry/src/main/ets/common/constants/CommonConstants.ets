export default class CommonConstants {
  static readonly INPUT_ACCOUNT_LENGTH = 11;
  static readonly INPUT_PASSWORD_LENGTH = 8;
  static readonly INPUT_PADDING_LEFT = 0;
  static readonly LOGIN_DELAY_TIME = 2000;
  static readonly COMMON_SPACE = 12;
  static readonly HOME_TITLE = '首页';
  static readonly HOME_CONNECT = '聊天';
  static readonly MINE_TITLE = '我的';
  static readonly LOGIN_METHODS_SPACE = 44;
  static readonly FULL_PARENT = '100%';
  static readonly BUTTON_WIDTH = '90%';
  static readonly SET_LIST_WIDTH = '45%';
  static readonly HOME_TAB_INDEX = 0;
  static readonly CONNECT_TAB_INDEX = 1;
  static readonly MINE_TAB_INDEX = 2;
  static readonly FULL_PERCENT: string = '100%';
  static readonly OPERATORS: string = '+-x÷';
  static readonly OPERATORS_PRIORITY: string = 'x÷';
  static readonly ADD: string = '+';
  static readonly MIN: string = '-';
  static readonly MUL: string = 'x';
  static readonly DIV: string = '÷'
  static readonly PERCENT_SIGN: string = '%';
  static readonly DoTS: string = '.';
  static readonly Two: number = 2;
  static readonly TEN: number = 10;
  static readonly ONE_HUNDRED: string = '100';
  static readonly INPUT_LENGTH_MAX: number = 9;
  static readonly NUM_MAX_LEN: number = 16;
  static readonly E: string = 'e';
  static readonly ZERO: string = '0';
  static readonly ZERO_DoTS: string = '0.';
}

  export  enum Symbol{
  ADD = 'add',
  MIN = 'min',
  MUL = 'mul',
  DIV = 'div',
  CLEAN = 'clean',
  DEL = 'del',
  EQU = 'equ'
}

  export enum Priority {
    HIGH = 2,
    MEDIUM = 1,
    LOW = 0
  }

  export enum SymbolicEnumeration {
  ADD='+',
  MIN='-0',
  MUL='x',
  DIV='÷'
}




