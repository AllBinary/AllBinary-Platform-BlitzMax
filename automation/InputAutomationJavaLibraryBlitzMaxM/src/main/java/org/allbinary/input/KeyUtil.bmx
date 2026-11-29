' Generated Code Do Not Modify
' package org.allbinary.input
' juses KeyEvent

Type KeyUtil Extends JObject
    

    Method jinit_KeyUtil:KeyUtil()
        Return Self
    End Method
End Type

Type KeyUtil_S
    Global jinst:KeyUtil_S

    Function jc:KeyUtil_S()
        If jinst = Null Then
            jinst = New KeyUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isNormallyDisplayed:Int(keyCode:Int)
        Select keyCode
        Case KeyEvent_S.jc().VK_SPACE, KeyEvent_S.jc().VK_COMMA, KeyEvent_S.jc().VK_MINUS, KeyEvent_S.jc().VK_PERIOD, KeyEvent_S.jc().VK_SLASH, KeyEvent_S.jc().VK_0, KeyEvent_S.jc().VK_1, KeyEvent_S.jc().VK_2, KeyEvent_S.jc().VK_3, KeyEvent_S.jc().VK_4, KeyEvent_S.jc().VK_5, KeyEvent_S.jc().VK_6, KeyEvent_S.jc().VK_7, KeyEvent_S.jc().VK_8, KeyEvent_S.jc().VK_9, KeyEvent_S.jc().VK_SEMICOLON, KeyEvent_S.jc().VK_EQUALS, KeyEvent_S.jc().VK_A, KeyEvent_S.jc().VK_B, KeyEvent_S.jc().VK_C, KeyEvent_S.jc().VK_D, KeyEvent_S.jc().VK_E, KeyEvent_S.jc().VK_F, KeyEvent_S.jc().VK_G, KeyEvent_S.jc().VK_H, KeyEvent_S.jc().VK_I, KeyEvent_S.jc().VK_J, KeyEvent_S.jc().VK_K, KeyEvent_S.jc().VK_L, KeyEvent_S.jc().VK_M, KeyEvent_S.jc().VK_N, KeyEvent_S.jc().VK_O, KeyEvent_S.jc().VK_P, KeyEvent_S.jc().VK_Q, KeyEvent_S.jc().VK_R, KeyEvent_S.jc().VK_S, KeyEvent_S.jc().VK_T, KeyEvent_S.jc().VK_U, KeyEvent_S.jc().VK_V, KeyEvent_S.jc().VK_W, KeyEvent_S.jc().VK_X, KeyEvent_S.jc().VK_Y, KeyEvent_S.jc().VK_Z, KeyEvent_S.jc().VK_OPEN_BRACKET, KeyEvent_S.jc().VK_BACK_SLASH, KeyEvent_S.jc().VK_CLOSE_BRACKET, KeyEvent_S.jc().VK_NUMPAD0, KeyEvent_S.jc().VK_NUMPAD1, KeyEvent_S.jc().VK_NUMPAD2, KeyEvent_S.jc().VK_NUMPAD3, KeyEvent_S.jc().VK_NUMPAD4, KeyEvent_S.jc().VK_NUMPAD5, KeyEvent_S.jc().VK_NUMPAD6, KeyEvent_S.jc().VK_NUMPAD7, KeyEvent_S.jc().VK_NUMPAD8, KeyEvent_S.jc().VK_NUMPAD9, KeyEvent_S.jc().VK_MULTIPLY, KeyEvent_S.jc().VK_ADD, KeyEvent_S.jc().VK_SEPARATER, KeyEvent_S.jc().VK_SUBTRACT, KeyEvent_S.jc().VK_DECIMAL, KeyEvent_S.jc().VK_DIVIDE
                Return True
        Default
                Return False
        End Select
        Return False
    End Function
End Type

