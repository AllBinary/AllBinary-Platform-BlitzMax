' Generated Code Do Not Modify
' package org.allbinary.input
' juses LogUtil StdUtil ABHashtable KeyEvent JInteger CommonStrings Exception

Type KeySingletonFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeySingletonFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_KeySingletonFactory:KeySingletonFactory()
        Self.jfields_KeySingletonFactory()
        Return Self
    End Method
End Type

Type KeySingletonFactory_S
    Global jinst:KeySingletonFactory_S
    Field keyStringHashtable:ABHashtable
    Field keyArray:JInteger[]

    Function jc:KeySingletonFactory_S()
        If jinst = Null Then
            jinst = New KeySingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.keyStringHashtable = StdUtil_S.getInstance().createHashtable()
        Self.keyArray = [JInteger(KeyEvent_S.jc().VK_0), JInteger(KeyEvent_S.jc().VK_1), JInteger(KeyEvent_S.jc().VK_2), JInteger(KeyEvent_S.jc().VK_3), JInteger(KeyEvent_S.jc().VK_4), JInteger(KeyEvent_S.jc().VK_5), JInteger(KeyEvent_S.jc().VK_6), JInteger(KeyEvent_S.jc().VK_7), JInteger(KeyEvent_S.jc().VK_8), JInteger(KeyEvent_S.jc().VK_9), JInteger(KeyEvent_S.jc().VK_A), JInteger(KeyEvent_S.jc().VK_B), JInteger(KeyEvent_S.jc().VK_C), JInteger(KeyEvent_S.jc().VK_D), JInteger(KeyEvent_S.jc().VK_E), JInteger(KeyEvent_S.jc().VK_F), JInteger(KeyEvent_S.jc().VK_G), JInteger(KeyEvent_S.jc().VK_H), JInteger(KeyEvent_S.jc().VK_I), JInteger(KeyEvent_S.jc().VK_J), JInteger(KeyEvent_S.jc().VK_K), JInteger(KeyEvent_S.jc().VK_L), JInteger(KeyEvent_S.jc().VK_M), JInteger(KeyEvent_S.jc().VK_N), JInteger(KeyEvent_S.jc().VK_O), JInteger(KeyEvent_S.jc().VK_Q), JInteger(KeyEvent_S.jc().VK_R), JInteger(KeyEvent_S.jc().VK_S), JInteger(KeyEvent_S.jc().VK_T), JInteger(KeyEvent_S.jc().VK_U), JInteger(KeyEvent_S.jc().VK_V), JInteger(KeyEvent_S.jc().VK_W), JInteger(KeyEvent_S.jc().VK_X), JInteger(KeyEvent_S.jc().VK_Y), JInteger(KeyEvent_S.jc().VK_Z), JInteger(KeyEvent_S.jc().VK_NUMPAD0), JInteger(KeyEvent_S.jc().VK_NUMPAD1), JInteger(KeyEvent_S.jc().VK_NUMPAD2), JInteger(KeyEvent_S.jc().VK_NUMPAD3), JInteger(KeyEvent_S.jc().VK_NUMPAD4), JInteger(KeyEvent_S.jc().VK_NUMPAD5), JInteger(KeyEvent_S.jc().VK_NUMPAD6), JInteger(KeyEvent_S.jc().VK_NUMPAD7), JInteger(KeyEvent_S.jc().VK_NUMPAD8), JInteger(KeyEvent_S.jc().VK_NUMPAD9), JInteger(KeyEvent_S.jc().VK_NUM_LOCK), JInteger(KeyEvent_S.jc().VK_F1), JInteger(KeyEvent_S.jc().VK_F2), JInteger(KeyEvent_S.jc().VK_F3), JInteger(KeyEvent_S.jc().VK_F4), JInteger(KeyEvent_S.jc().VK_F5), JInteger(KeyEvent_S.jc().VK_F6), JInteger(KeyEvent_S.jc().VK_F7), JInteger(KeyEvent_S.jc().VK_F8), JInteger(KeyEvent_S.jc().VK_F9), JInteger(KeyEvent_S.jc().VK_F10), JInteger(KeyEvent_S.jc().VK_F11), JInteger(KeyEvent_S.jc().VK_F12), JInteger(KeyEvent_S.jc().VK_F13), JInteger(KeyEvent_S.jc().VK_F14), JInteger(KeyEvent_S.jc().VK_F15), JInteger(KeyEvent_S.jc().VK_F16), JInteger(KeyEvent_S.jc().VK_F17), JInteger(KeyEvent_S.jc().VK_F18), JInteger(KeyEvent_S.jc().VK_F19), JInteger(KeyEvent_S.jc().VK_F20), JInteger(KeyEvent_S.jc().VK_F21), JInteger(KeyEvent_S.jc().VK_F22), JInteger(KeyEvent_S.jc().VK_F23), JInteger(KeyEvent_S.jc().VK_F24), JInteger(KeyEvent_S.jc().VK_ACCEPT), JInteger(KeyEvent_S.jc().VK_ADD), JInteger(KeyEvent_S.jc().VK_AGAIN), JInteger(KeyEvent_S.jc().VK_ALL_CANDIDATES), JInteger(KeyEvent_S.jc().VK_ALPHANUMERIC), JInteger(KeyEvent_S.jc().VK_ALT), JInteger(KeyEvent_S.jc().VK_ALT_GRAPH), JInteger(KeyEvent_S.jc().VK_AMPERSAND), JInteger(KeyEvent_S.jc().VK_ASTERISK), JInteger(KeyEvent_S.jc().VK_AT), JInteger(KeyEvent_S.jc().VK_BACK_QUOTE), JInteger(KeyEvent_S.jc().VK_BACK_SLASH), JInteger(KeyEvent_S.jc().VK_BACK_SPACE), JInteger(KeyEvent_S.jc().VK_BEGIN), JInteger(KeyEvent_S.jc().VK_BRACELEFT), JInteger(KeyEvent_S.jc().VK_BRACERIGHT), JInteger(KeyEvent_S.jc().VK_CANCEL), JInteger(KeyEvent_S.jc().VK_CAPS_LOCK), JInteger(KeyEvent_S.jc().VK_CIRCUMFLEX), JInteger(KeyEvent_S.jc().VK_CLEAR), JInteger(KeyEvent_S.jc().VK_CLOSE_BRACKET), JInteger(KeyEvent_S.jc().VK_CODE_INPUT), JInteger(KeyEvent_S.jc().VK_COLON), JInteger(KeyEvent_S.jc().VK_COMMA), JInteger(KeyEvent_S.jc().VK_COMPOSE), JInteger(KeyEvent_S.jc().VK_CONTEXT_MENU), JInteger(KeyEvent_S.jc().VK_CONTROL), JInteger(KeyEvent_S.jc().VK_CONVERT), JInteger(KeyEvent_S.jc().VK_COPY), JInteger(KeyEvent_S.jc().VK_CUT), JInteger(KeyEvent_S.jc().VK_DEAD_ABOVEDOT), JInteger(KeyEvent_S.jc().VK_DEAD_ABOVERING), JInteger(KeyEvent_S.jc().VK_DEAD_ACUTE), JInteger(KeyEvent_S.jc().VK_DEAD_BREVE), JInteger(KeyEvent_S.jc().VK_DEAD_CARON), JInteger(KeyEvent_S.jc().VK_DEAD_CEDILLA), JInteger(KeyEvent_S.jc().VK_DEAD_CIRCUMFLEX), JInteger(KeyEvent_S.jc().VK_DEAD_DIAERESIS), JInteger(KeyEvent_S.jc().VK_DEAD_DOUBLEACUTE), JInteger(KeyEvent_S.jc().VK_DEAD_GRAVE), JInteger(KeyEvent_S.jc().VK_DEAD_IOTA), JInteger(KeyEvent_S.jc().VK_DEAD_MACRON), JInteger(KeyEvent_S.jc().VK_DEAD_OGONEK), JInteger(KeyEvent_S.jc().VK_DEAD_SEMIVOICED_SOUND), JInteger(KeyEvent_S.jc().VK_DEAD_TILDE), JInteger(KeyEvent_S.jc().VK_DEAD_VOICED_SOUND), JInteger(KeyEvent_S.jc().VK_DECIMAL), JInteger(KeyEvent_S.jc().VK_DELETE), JInteger(KeyEvent_S.jc().VK_DIVIDE), JInteger(KeyEvent_S.jc().VK_DOLLAR), JInteger(KeyEvent_S.jc().VK_DOWN), JInteger(KeyEvent_S.jc().VK_END), JInteger(KeyEvent_S.jc().VK_ENTER), JInteger(KeyEvent_S.jc().VK_EQUALS), JInteger(KeyEvent_S.jc().VK_ESCAPE), JInteger(KeyEvent_S.jc().VK_EURO_SIGN), JInteger(KeyEvent_S.jc().VK_EXCLAMATION_MARK), JInteger(KeyEvent_S.jc().VK_FINAL), JInteger(KeyEvent_S.jc().VK_FIND), JInteger(KeyEvent_S.jc().VK_FULL_WIDTH), JInteger(KeyEvent_S.jc().VK_GREATER), JInteger(KeyEvent_S.jc().VK_HALF_WIDTH), JInteger(KeyEvent_S.jc().VK_HELP), JInteger(KeyEvent_S.jc().VK_HIRAGANA), JInteger(KeyEvent_S.jc().VK_HOME), JInteger(KeyEvent_S.jc().VK_INPUT_METHOD_ON_OFF), JInteger(KeyEvent_S.jc().VK_INSERT), JInteger(KeyEvent_S.jc().VK_INVERTED_EXCLAMATION_MARK), JInteger(KeyEvent_S.jc().VK_JAPANESE_HIRAGANA), JInteger(KeyEvent_S.jc().VK_JAPANESE_KATAKANA), JInteger(KeyEvent_S.jc().VK_JAPANESE_ROMAN), JInteger(KeyEvent_S.jc().VK_KANA), JInteger(KeyEvent_S.jc().VK_KANA_LOCK), JInteger(KeyEvent_S.jc().VK_KANJI), JInteger(KeyEvent_S.jc().VK_KATAKANA), JInteger(KeyEvent_S.jc().VK_KP_DOWN), JInteger(KeyEvent_S.jc().VK_KP_LEFT), JInteger(KeyEvent_S.jc().VK_KP_RIGHT), JInteger(KeyEvent_S.jc().VK_KP_UP), JInteger(KeyEvent_S.jc().VK_LEFT), JInteger(KeyEvent_S.jc().VK_LEFT_PARENTHESIS), JInteger(KeyEvent_S.jc().VK_LESS), JInteger(KeyEvent_S.jc().VK_META), JInteger(KeyEvent_S.jc().VK_MINUS), JInteger(KeyEvent_S.jc().VK_MODECHANGE), JInteger(KeyEvent_S.jc().VK_MULTIPLY), JInteger(KeyEvent_S.jc().VK_NONCONVERT), JInteger(KeyEvent_S.jc().VK_NUMBER_SIGN), JInteger(KeyEvent_S.jc().VK_OPEN_BRACKET), JInteger(KeyEvent_S.jc().VK_PAGE_DOWN), JInteger(KeyEvent_S.jc().VK_PAGE_UP), JInteger(KeyEvent_S.jc().VK_PASTE), JInteger(KeyEvent_S.jc().VK_PAUSE), JInteger(KeyEvent_S.jc().VK_PERIOD), JInteger(KeyEvent_S.jc().VK_PLUS), JInteger(KeyEvent_S.jc().VK_PREVIOUS_CANDIDATE), JInteger(KeyEvent_S.jc().VK_PRINTSCREEN), JInteger(KeyEvent_S.jc().VK_PROPS), JInteger(KeyEvent_S.jc().VK_QUOTE), JInteger(KeyEvent_S.jc().VK_QUOTEDBL), JInteger(KeyEvent_S.jc().VK_RIGHT), JInteger(KeyEvent_S.jc().VK_RIGHT_PARENTHESIS), JInteger(KeyEvent_S.jc().VK_SCROLL_LOCK), JInteger(KeyEvent_S.jc().VK_SEMICOLON), JInteger(KeyEvent_S.jc().VK_SEPARATER), JInteger(KeyEvent_S.jc().VK_SEPARATOR), JInteger(KeyEvent_S.jc().VK_SHIFT), JInteger(KeyEvent_S.jc().VK_SLASH), JInteger(KeyEvent_S.jc().VK_SPACE), JInteger(KeyEvent_S.jc().VK_STOP), JInteger(KeyEvent_S.jc().VK_SUBTRACT), JInteger(KeyEvent_S.jc().VK_TAB), JInteger(KeyEvent_S.jc().VK_UNDEFINED), JInteger(KeyEvent_S.jc().VK_UNDERSCORE), JInteger(KeyEvent_S.jc().VK_UNDO), JInteger(KeyEvent_S.jc().VK_UP), JInteger(KeyEvent_S.jc().VK_WINDOWS)]
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Try
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < KeySingletonFactory_S.jc().keyArray.Length
                Local keyAsString:String = KeyEvent_S.getKeyText(KeySingletonFactory_S.jc().keyArray[index])
                KeySingletonFactory_S.jc().keyStringHashtable.put(keyAsString, KeySingletonFactory_S.jc().keyArray[index])
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, "KeySingleFactory", STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getHashtable:ABHashtable()
        Return KeySingletonFactory_S.jc().keyStringHashtable
    End Function
    

    Function getInstance:JInteger(index:Int)
        Return JInteger_S.valueOf(index)
    End Function
    

    Function getArray:JInteger[]()
        Return KeySingletonFactory_S.jc().keyArray
    End Function
End Type

