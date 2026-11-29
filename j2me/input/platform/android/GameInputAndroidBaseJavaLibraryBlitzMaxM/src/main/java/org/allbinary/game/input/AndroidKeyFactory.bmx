' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ActivityFractureUtil LogUtil AndroidGameKey KeyEvent CommonPhoneStrings AbPathData CommonStrings Input

Type AndroidKeyFactory Extends ActivityFractureUtil
    Field logUtil_t:LogUtil
    Field UNKNOWN:AndroidGameKey
    Field KEYCODE_BUTTON_L1:AndroidGameKey
    Field KEYCODE_BUTTON_R1:AndroidGameKey
    Field KEYCODE_BUTTON_THUMBR:AndroidGameKey
    Field KEYCODE_BUTTON_THUMBL:AndroidGameKey
    Field KEYCODE_BUTTON_START:AndroidGameKey
    Field KEYCODE_BUTTON_MODE:AndroidGameKey
    Field KEYCODE_BUTTON_B:AndroidGameKey
    Field KEYCODE_BUTTON_A:AndroidGameKey
    Field KEYCODE_BUTTON_X:AndroidGameKey
    Field KEYCODE_BUTTON_Y:AndroidGameKey
    Field KEYCODE_BUTTON_L2:AndroidGameKey
    Field KEYCODE_BUTTON_R2:AndroidGameKey
    Field KEYCODE_BUTTON_SELECT:AndroidGameKey
    Field KEYCODE_BUTTON_C:AndroidGameKey
    Field KEYCODE_BUTTON_Z:AndroidGameKey
    Field KEYCODE_BUTTON_1:AndroidGameKey
    Field KEYCODE_BUTTON_10:AndroidGameKey
    Field KEYCODE_BUTTON_11:AndroidGameKey
    Field KEYCODE_BUTTON_12:AndroidGameKey
    Field KEYCODE_BUTTON_13:AndroidGameKey
    Field KEYCODE_BUTTON_14:AndroidGameKey
    Field KEYCODE_BUTTON_15:AndroidGameKey
    Field KEYCODE_BUTTON_16:AndroidGameKey
    Field KEYCODE_BUTTON_2:AndroidGameKey
    Field KEYCODE_BUTTON_3:AndroidGameKey
    Field KEYCODE_BUTTON_4:AndroidGameKey
    Field KEYCODE_BUTTON_5:AndroidGameKey
    Field KEYCODE_BUTTON_6:AndroidGameKey
    Field KEYCODE_BUTTON_7:AndroidGameKey
    Field KEYCODE_BUTTON_8:AndroidGameKey
    Field KEYCODE_BUTTON_9:AndroidGameKey
    Field SOFT_LEFT:AndroidGameKey
    Field SOFT_RIGHT:AndroidGameKey
    Field HOME:AndroidGameKey
    Field BACK:AndroidGameKey
    Field CALL:AndroidGameKey
    Field ENDCALL:AndroidGameKey
    Field ZERO:AndroidGameKey
    Field ONE:AndroidGameKey
    Field TWO:AndroidGameKey
    Field THREE:AndroidGameKey
    Field FOUR:AndroidGameKey
    Field FIVE:AndroidGameKey
    Field SIX:AndroidGameKey
    Field SEVEN:AndroidGameKey
    Field EIGHT:AndroidGameKey
    Field NINE:AndroidGameKey
    Field STAR:AndroidGameKey
    Field POUND:AndroidGameKey
    Field DPAD_UP:AndroidGameKey
    Field DPAD_DOWN:AndroidGameKey
    Field DPAD_LEFT:AndroidGameKey
    Field DPAD_RIGHT:AndroidGameKey
    Field DPAD_CENTER:AndroidGameKey
    Field VOLUME_UP:AndroidGameKey
    Field VOLUME_DOWN:AndroidGameKey
    Field POWER:AndroidGameKey
    Field CAMERA:AndroidGameKey
    Field CLEAR:AndroidGameKey
    Field A:AndroidGameKey
    Field B:AndroidGameKey
    Field C:AndroidGameKey
    Field D:AndroidGameKey
    Field E:AndroidGameKey
    Field F:AndroidGameKey
    Field G:AndroidGameKey
    Field H:AndroidGameKey
    Field I:AndroidGameKey
    Field J:AndroidGameKey
    Field K:AndroidGameKey
    Field L:AndroidGameKey
    Field M:AndroidGameKey
    Field N:AndroidGameKey
    Field O:AndroidGameKey
    Field P:AndroidGameKey
    Field Q:AndroidGameKey
    Field R:AndroidGameKey
    Field S:AndroidGameKey
    Field T:AndroidGameKey
    Field U:AndroidGameKey
    Field V:AndroidGameKey
    Field W:AndroidGameKey
    Field X:AndroidGameKey
    Field Y:AndroidGameKey
    Field Z:AndroidGameKey
    Field COMMA:AndroidGameKey
    Field PERIOD:AndroidGameKey
    Field ALT_LEFT:AndroidGameKey
    Field ALT_RIGHT:AndroidGameKey
    Field SHIFT_LEFT:AndroidGameKey
    Field SHIFT_RIGHT:AndroidGameKey
    Field TAB:AndroidGameKey
    Field SPACE:AndroidGameKey
    Field SYM:AndroidGameKey
    Field EXPLORER:AndroidGameKey
    Field ENVELOPE:AndroidGameKey
    Field ENTER:AndroidGameKey
    Field DEL:AndroidGameKey
    Field GRAVE:AndroidGameKey
    Field MINUS:AndroidGameKey
    Field EQUALS:AndroidGameKey
    Field LEFT_BRACKET:AndroidGameKey
    Field RIGHT_BRACKET:AndroidGameKey
    Field BACKSLASH:AndroidGameKey
    Field SEMICOLON:AndroidGameKey
    Field APOSTROPHE:AndroidGameKey
    Field SLASH:AndroidGameKey
    Field AT:AndroidGameKey
    Field NUM:AndroidGameKey
    Field HEADSETHOOK:AndroidGameKey
    Field FOCUS:AndroidGameKey
    Field PLUS:AndroidGameKey
    Field MENU:AndroidGameKey
    Field NOTIFICATION:AndroidGameKey
    Field SEARCH:AndroidGameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidKeyFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.UNKNOWN = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_UNKNOWN, "UNKNOWN")
        Self.KEYCODE_BUTTON_L1 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_R1 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_THUMBR = Self.UNKNOWN
        Self.KEYCODE_BUTTON_THUMBL = Self.UNKNOWN
        Self.KEYCODE_BUTTON_START = Self.UNKNOWN
        Self.KEYCODE_BUTTON_MODE = Self.UNKNOWN
        Self.KEYCODE_BUTTON_B = Self.UNKNOWN
        Self.KEYCODE_BUTTON_A = Self.UNKNOWN
        Self.KEYCODE_BUTTON_X = Self.UNKNOWN
        Self.KEYCODE_BUTTON_Y = Self.UNKNOWN
        Self.KEYCODE_BUTTON_L2 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_R2 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_SELECT = Self.UNKNOWN
        Self.KEYCODE_BUTTON_C = Self.UNKNOWN
        Self.KEYCODE_BUTTON_Z = Self.UNKNOWN
        Self.KEYCODE_BUTTON_1 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_10 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_11 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_12 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_13 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_14 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_15 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_16 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_2 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_3 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_4 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_5 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_6 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_7 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_8 = Self.UNKNOWN
        Self.KEYCODE_BUTTON_9 = Self.UNKNOWN
        Self.SOFT_LEFT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SOFT_LEFT, "SOFT_LEFT")
        Self.SOFT_RIGHT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SOFT_RIGHT, "SOFT_RIGHT")
        Self.HOME = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_HOME, "HOME")
        Self.BACK = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BACK, "BACK")
        Self.CALL = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_CALL, "CALL")
        Self.ENDCALL = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_ENDCALL, "ENDCALL")
        Self.ZERO = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_0, CommonPhoneStrings_S.getInstance().ZERO)
        Self.ONE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_1, CommonPhoneStrings_S.getInstance().ONE)
        Self.TWO = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_2, CommonPhoneStrings_S.getInstance().TWO)
        Self.THREE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_3, CommonPhoneStrings_S.getInstance().THREE)
        Self.FOUR = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_4, CommonPhoneStrings_S.getInstance().FOUR)
        Self.FIVE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_5, CommonPhoneStrings_S.getInstance().FIVE)
        Self.SIX = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_6, CommonPhoneStrings_S.getInstance().SIX)
        Self.SEVEN = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_7, CommonPhoneStrings_S.getInstance().SEVEN)
        Self.EIGHT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_8, CommonPhoneStrings_S.getInstance().EIGHT)
        Self.NINE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_9, CommonPhoneStrings_S.getInstance().NINE)
        Self.STAR = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_STAR, CommonPhoneStrings_S.getInstance().STAR)
        Self.POUND = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_POUND, CommonPhoneStrings_S.getInstance().POUND)
        Self.DPAD_UP = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DPAD_UP, "UP")
        Self.DPAD_DOWN = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DPAD_DOWN, "DOWN")
        Self.DPAD_LEFT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DPAD_LEFT, "LEFT")
        Self.DPAD_RIGHT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DPAD_RIGHT, "RIGHT")
        Self.DPAD_CENTER = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DPAD_CENTER, "CENTER")
        Self.VOLUME_UP = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_VOLUME_UP, "VOLUME_UP")
        Self.VOLUME_DOWN = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_VOLUME_DOWN, "VOLUME_DOWN")
        Self.POWER = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_POWER, "POWER")
        Self.CAMERA = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_CAMERA, "CAMERA")
        Self.CLEAR = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_CLEAR, "CLEAR")
        Self.A = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_A, "A")
        Self.B = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_B, "B")
        Self.C = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_C, "C")
        Self.D = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_D, "D")
        Self.E = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_E, "E")
        Self.F = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_F, "F")
        Self.G = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_G, "G")
        Self.H = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_H, "H")
        Self.I = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_I, "I")
        Self.J = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_J, "J")
        Self.K = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_K, "K")
        Self.L = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_L, "L")
        Self.M = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_M, "M")
        Self.N = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_N, "N")
        Self.O = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_O, "O")
        Self.P = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_P, "P")
        Self.Q = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_Q, "Q")
        Self.R = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_R, "R")
        Self.S = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_S, "S")
        Self.T = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_T, "T")
        Self.U = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_U, "U")
        Self.V = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_V, "V")
        Self.W = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_W, "W")
        Self.X = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_X, "X")
        Self.Y = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_Y, "Y")
        Self.Z = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_Z, "Z")
        Self.COMMA = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_COMMA, "COMMA")
        Self.PERIOD = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_PERIOD, AbPathData_S.getInstance().EXTENSION_SEP)
        Self.ALT_LEFT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_ALT_LEFT, "ALT_LEFT")
        Self.ALT_RIGHT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_ALT_RIGHT, "ALT_RIGHT")
        Self.SHIFT_LEFT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SHIFT_LEFT, "SHIFT_LEFT")
        Self.SHIFT_RIGHT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SHIFT_RIGHT, "SHIFT_RIGHT")
        Self.TAB = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_TAB, "TAB")
        Self.SPACE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SPACE, "SPACE")
        Self.SYM = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SYM, "SYM")
        Self.EXPLORER = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_EXPLORER, "EXPLORER")
        Self.ENVELOPE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_ENVELOPE, "ENVELOPE")
        Self.ENTER = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_ENTER, "ENTER")
        Self.DEL = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_DEL, "DEL")
        Self.GRAVE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_GRAVE, "GRAVE")
        Self.MINUS = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_MINUS, "MINUS")
        Self.EQUALS = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_EQUALS, "EQUALS")
        Self.LEFT_BRACKET = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_LEFT_BRACKET, "LEFT_BRACKET")
        Self.RIGHT_BRACKET = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_RIGHT_BRACKET, "RIGHT_BRACKET")
        Self.BACKSLASH = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BACKSLASH, "BACKSLASH")
        Self.SEMICOLON = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SEMICOLON, "SEMICOLON")
        Self.APOSTROPHE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_APOSTROPHE, "APOSTROPHE")
        Self.SLASH = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SLASH, "SLASH")
        Self.AT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_AT, "AT")
        Self.NUM = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_NUM, "NUM")
        Self.HEADSETHOOK = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_HEADSETHOOK, "HEADSETHOOK")
        Self.FOCUS = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_FOCUS, "FOCUS")
        Self.PLUS = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_PLUS, "PLUS")
        Self.MENU = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_MENU, "MENU")
        Self.NOTIFICATION = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_NOTIFICATION, "NOTIFICATION")
        Self.SEARCH = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_SEARCH, "SEARCH")
    End Method

    Method jinit_AndroidKeyFactory:AndroidKeyFactory()
        Self.jinit_ActivityFractureUtil()
        Self.jfields_AndroidKeyFactory()
        Return Self
    End Method
    

    Method init()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF("Start/End", Self, commonStrings_l.INIT)
    End Method
    

    Method isSubmission:Int(input_l:Input)
        If input_l = Self.ENTER Then
            Return True
        ElseIf input_l = Self.DPAD_CENTER Then
            Return True
        End If
        Return False
    End Method
    

    Method isDelete:Int(input_l:Input)
        Return False
    End Method
    

    Method isBackSpace:Int(input_l:Input)
        If input_l = Self.DEL Then
            Return True
        End If
        Return False
    End Method
    

    Method isLeft:Int(input_l:Input)
        If input_l = Self.DPAD_LEFT Then
            Return True
        End If
        Return False
    End Method
    

    Method isRight:Int(input_l:Input)
        If input_l = Self.DPAD_RIGHT Then
            Return True
        End If
        Return False
    End Method
    

    Method isUp:Int(input_l:Input)
        If input_l = Self.DPAD_UP Then
            Return True
        End If
        Return False
    End Method
    

    Method isDown:Int(input_l:Input)
        If input_l = Self.DPAD_DOWN Then
            Return True
        End If
        Return False
    End Method
    

    Method isEnter:Int(input_l:Input)
        If input_l = Self.DPAD_CENTER Then
            Return True
        ElseIf input_l = Self.ENTER Then
            Return True
        ElseIf input_l = Self.CALL Then
            Return True
        End If
        Return False
    End Method
End Type

Type AndroidKeyFactory_S
    Global jinst:AndroidKeyFactory_S

    Function jc:AndroidKeyFactory_S()
        If jinst = Null Then
            jinst = New AndroidKeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

