' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ABKeyEventWrapper PCGameKey PositionStrings CommonPhoneStrings CommonSeps Input

Type PCKeyFactory Extends JObject
    Field keyEventWrapper_PCKeyFactory:ABKeyEventWrapper
    Field UNKNOWN:PCGameKey
    Field ENTER:PCGameKey
    Field _A:PCGameKey
    Field _B:PCGameKey
    Field _C:PCGameKey
    Field _D:PCGameKey
    Field _E:PCGameKey
    Field _F:PCGameKey
    Field _G:PCGameKey
    Field _H:PCGameKey
    Field _I:PCGameKey
    Field _J:PCGameKey
    Field _K:PCGameKey
    Field _L:PCGameKey
    Field _M:PCGameKey
    Field _N:PCGameKey
    Field _O:PCGameKey
    Field _P:PCGameKey
    Field _Q:PCGameKey
    Field _R:PCGameKey
    Field _S:PCGameKey
    Field _T:PCGameKey
    Field _U:PCGameKey
    Field _V:PCGameKey
    Field _W:PCGameKey
    Field _X:PCGameKey
    Field _Y:PCGameKey
    Field _Z:PCGameKey
    Field a:PCGameKey
    Field b:PCGameKey
    Field c:PCGameKey
    Field d:PCGameKey
    Field e:PCGameKey
    Field f:PCGameKey
    Field g:PCGameKey
    Field h:PCGameKey
    Field i:PCGameKey
    Field j:PCGameKey
    Field k:PCGameKey
    Field l:PCGameKey
    Field m:PCGameKey
    Field n:PCGameKey
    Field o:PCGameKey
    Field p:PCGameKey
    Field q:PCGameKey
    Field r_t:PCGameKey
    Field s:PCGameKey
    Field t:PCGameKey
    Field u:PCGameKey
    Field v:PCGameKey
    Field w:PCGameKey
    Field x:PCGameKey
    Field y:PCGameKey
    Field z:PCGameKey
    Field ZERO:PCGameKey
    Field ONE:PCGameKey
    Field TWO:PCGameKey
    Field THREE:PCGameKey
    Field FOUR:PCGameKey
    Field FIVE:PCGameKey
    Field SIX:PCGameKey
    Field SEVEN:PCGameKey
    Field EIGHT:PCGameKey
    Field NINE:PCGameKey
    Field DPAD_UP:PCGameKey
    Field DPAD_DOWN:PCGameKey
    Field DPAD_LEFT:PCGameKey
    Field DPAD_RIGHT:PCGameKey
    Field DPAD_UP2:PCGameKey
    Field DPAD_DOWN2:PCGameKey
    Field DPAD_LEFT2:PCGameKey
    Field DPAD_RIGHT2:PCGameKey
    Field COMMA:PCGameKey
    Field SPACE:PCGameKey
    Field DEL:PCGameKey
    Field STAR:PCGameKey
    Field QUESTION:PCGameKey
    Field PERIOD:PCGameKey
    Field ESCAPE:PCGameKey
    Field BACK_SPACE:PCGameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PCKeyFactory()
        Self.keyEventWrapper_PCKeyFactory = ABKeyEventWrapper_S.getInstance()
        Self.UNKNOWN = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_UNDEFINED, "UNKNOWN")
        Self.ENTER = New PCGameKey.jinit_PCGameKey(5, "Enter")
        Self._A = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_A, "A")
        Self._B = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_B, "B")
        Self._C = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_C, "C")
        Self._D = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_D, "D")
        Self._E = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_E, "E")
        Self._F = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_F, "F")
        Self._G = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_G, "G")
        Self._H = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_H, "H")
        Self._I = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_I, "I")
        Self._J = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_J, "J")
        Self._K = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_K, "K")
        Self._L = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_L, "L")
        Self._M = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_M, "M")
        Self._N = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_N, "N")
        Self._O = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_O, "O")
        Self._P = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_P, "P")
        Self._Q = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_Q, "Q")
        Self._R = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_R, "R")
        Self._S = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_S, "S")
        Self._T = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_T, "T")
        Self._U = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_U, "U")
        Self._V = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_V, "V")
        Self._W = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_W, "W")
        Self._X = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_X, "X")
        Self._Y = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_Y, "Y")
        Self._Z = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_Z, "Z")
        Self.a = New PCGameKey.jinit_PCGameKey(97, "a")
        Self.b = New PCGameKey.jinit_PCGameKey(98, "b")
        Self.c = New PCGameKey.jinit_PCGameKey(99, "c")
        Self.d = New PCGameKey.jinit_PCGameKey(100, "d")
        Self.e = New PCGameKey.jinit_PCGameKey(101, "e")
        Self.f = New PCGameKey.jinit_PCGameKey(102, "f")
        Self.g = New PCGameKey.jinit_PCGameKey(103, "g")
        Self.h = New PCGameKey.jinit_PCGameKey(104, "h")
        Self.i = New PCGameKey.jinit_PCGameKey(105, "i")
        Self.j = New PCGameKey.jinit_PCGameKey(106, "j")
        Self.k = New PCGameKey.jinit_PCGameKey(107, "k")
        Self.l = New PCGameKey.jinit_PCGameKey(108, "l")
        Self.m = New PCGameKey.jinit_PCGameKey(109, "m")
        Self.n = New PCGameKey.jinit_PCGameKey(110, "n")
        Self.o = New PCGameKey.jinit_PCGameKey(111, "o")
        Self.p = New PCGameKey.jinit_PCGameKey(112, "p")
        Self.q = New PCGameKey.jinit_PCGameKey(113, "q")
        Self.r_t = New PCGameKey.jinit_PCGameKey(114, "r")
        Self.s = New PCGameKey.jinit_PCGameKey(115, "s")
        Self.t = New PCGameKey.jinit_PCGameKey(116, "t")
        Self.u = New PCGameKey.jinit_PCGameKey(117, "u")
        Self.v = New PCGameKey.jinit_PCGameKey(118, "v")
        Self.w = New PCGameKey.jinit_PCGameKey(119, "w")
        Self.x = New PCGameKey.jinit_PCGameKey(120, PositionStrings_S.getInstance().X)
        Self.y = New PCGameKey.jinit_PCGameKey(121, PositionStrings_S.getInstance().Y)
        Self.z = New PCGameKey.jinit_PCGameKey(122, "z")
        Self.ZERO = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_0, CommonPhoneStrings_S.getInstance().ZERO)
        Self.ONE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_1, CommonPhoneStrings_S.getInstance().ONE)
        Self.TWO = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_2, CommonPhoneStrings_S.getInstance().TWO)
        Self.THREE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_3, CommonPhoneStrings_S.getInstance().THREE)
        Self.FOUR = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_4, CommonPhoneStrings_S.getInstance().FOUR)
        Self.FIVE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_5, CommonPhoneStrings_S.getInstance().FIVE)
        Self.SIX = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_6, CommonPhoneStrings_S.getInstance().SIX)
        Self.SEVEN = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_7, CommonPhoneStrings_S.getInstance().SEVEN)
        Self.EIGHT = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_8, CommonPhoneStrings_S.getInstance().EIGHT)
        Self.NINE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_9, CommonPhoneStrings_S.getInstance().NINE)
        Self.DPAD_UP = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_UP, CommonPhoneStrings_S.getInstance().UP)
        Self.DPAD_DOWN = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_DOWN, CommonPhoneStrings_S.getInstance().DOWN)
        Self.DPAD_LEFT = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_LEFT, CommonPhoneStrings_S.getInstance().LEFT)
        Self.DPAD_RIGHT = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_RIGHT, CommonPhoneStrings_S.getInstance().RIGHT)
        Self.DPAD_UP2 = Self.DPAD_UP
        Self.DPAD_DOWN2 = Self.DPAD_DOWN
        Self.DPAD_LEFT2 = Self.DPAD_LEFT
        Self.DPAD_RIGHT2 = Self.DPAD_RIGHT
        Self.COMMA = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_COMMA, "COMMA")
        Self.SPACE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_SPACE, "SPACE")
        Self.DEL = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_DELETE, "DEL")
        Self.STAR = New PCGameKey.jinit_PCGameKey(42, CommonPhoneStrings_S.getInstance().STAR)
        Self.QUESTION = New PCGameKey.jinit_PCGameKey(47, "?")
        Self.PERIOD = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_PERIOD, CommonSeps_S.getInstance().PERIOD)
        Self.ESCAPE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_ESCAPE, "Esc")
        Self.BACK_SPACE = New PCGameKey.jinit_PCGameKey(Self.keyEventWrapper_PCKeyFactory.VK_BACK_SPACE, "Backspace")
    End Method

    Method jinit_PCKeyFactory:PCKeyFactory()
        Self.jfields_PCKeyFactory()
        Return Self
    End Method
    

    Method isSubmission:Int(input_l:Input)
        If Object(input_l) = Object(Self.ENTER) Then
            Return True
        End If
        Return False
    End Method
    

    Method isDelete:Int(input_l:Input)
        If Object(input_l) = Object(Self.DEL) Then
            Return True
        End If
        Return False
    End Method
    

    Method isBackSpace:Int(input_l:Input)
        If Object(input_l) = Object(Self.BACK_SPACE) Then
            Return True
        End If
        Return False
    End Method
    

    Method isUp:Int(input_l:Input)
        If (Object(input_l) = Object(Self.DPAD_UP)) Or (Object(input_l) = Object(Self.DPAD_UP2)) Then
            Return True
        End If
        Return False
    End Method
    

    Method isDown:Int(input_l:Input)
        If (Object(input_l) = Object(Self.DPAD_DOWN)) Or (Object(input_l) = Object(Self.DPAD_DOWN2)) Then
            Return True
        End If
        Return False
    End Method
    

    Method isLeft:Int(input_l:Input)
        If (Object(input_l) = Object(Self.DPAD_LEFT)) Or (Object(input_l) = Object(Self.DPAD_LEFT2)) Then
            Return True
        End If
        Return False
    End Method
    

    Method isRight:Int(input_l:Input)
        If (Object(input_l) = Object(Self.DPAD_RIGHT)) Or (Object(input_l) = Object(Self.DPAD_RIGHT2)) Then
            Return True
        End If
        Return False
    End Method
    

    Method isEnter:Int(input_l:Input)
        If Object(input_l) = Object(Self.ENTER) Then
            Return True
        End If
        Return False
    End Method
End Type

Type PCKeyFactory_S
    Global jinst:PCKeyFactory_S
    Field SINGLETON:PCKeyFactory

    Function jc:PCKeyFactory_S()
        If jinst = Null Then
            jinst = New PCKeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PCKeyFactory.jinit_PCKeyFactory()
    End Method
    

    Function getInstance:PCKeyFactory()
        Return PCKeyFactory_S.jc().SINGLETON
    End Function
End Type

