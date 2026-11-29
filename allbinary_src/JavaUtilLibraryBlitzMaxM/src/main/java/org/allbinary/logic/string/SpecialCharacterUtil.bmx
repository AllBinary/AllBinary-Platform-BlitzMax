' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses CommonSeps CommonPhoneStrings StringUtil StdUtil HashMap MathData AbPathData

Type SpecialCharacterUtil Extends JObject

    Method jinit_SpecialCharacterUtil:SpecialCharacterUtil()
        Return Self
    End Method
End Type

Type SpecialCharacterUtil_S
    Global jinst:SpecialCharacterUtil_S

    Function jc:SpecialCharacterUtil_S()
        If jinst = Null Then
            jinst = New SpecialCharacterUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getHashMap:HashMap()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put("!", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("@", stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonPhoneStrings_l.POUND, stringUtil_l.EMPTY_STRING)
        hashMap_l.put("$", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("%", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("^", stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.AMPERSAND, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonPhoneStrings_l.STAR, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.PARENTHESIS_OPEN, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.PARENTHESIS_CLOSE, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.DASH, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.UNDERSCORE, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(MathData_S.getInstance().PLUS, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(commonSeps_l.EQUALS, stringUtil_l.EMPTY_STRING)
        hashMap_l.put("\", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("|", stringUtil_l.EMPTY_STRING)
        hashMap_l.put(AbPathData_S.getInstance().EXTENSION_SEP, stringUtil_l.EMPTY_STRING)
        hashMap_l.put(",", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("<", stringUtil_l.EMPTY_STRING)
        hashMap_l.put(">", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("?", stringUtil_l.EMPTY_STRING)
        hashMap_l.put(AbPathData_S.getInstance().SEPARATOR, stringUtil_l.EMPTY_STRING)
        hashMap_l.put("~~", stringUtil_l.EMPTY_STRING)
        hashMap_l.put("`", stringUtil_l.EMPTY_STRING)
        Return hashMap_l
    End Function
End Type

