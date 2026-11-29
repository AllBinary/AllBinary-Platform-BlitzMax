' Generated Code Do Not Modify
' package org.allbinary.data
' juses CommonSeps StringValidationUtil BasicArrayListD BasicArrayList Tokenizer StringMaker JCharacter Exception

Type CamelCaseUtil Extends JObject
    Field commonSeps_CamelCaseUtil_t:CommonSeps

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CamelCaseUtil()
        Self.commonSeps_CamelCaseUtil_t = CommonSeps_S.getInstance()
    End Method

    Method jinit_CamelCaseUtil:CamelCaseUtil()
        Self.jfields_CamelCaseUtil()
        Return Self
    End Method
    

    Method getAsCamelCase:String(string__l:String, stringBuilder:StringMaker)
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        stringBuilder.delete_(0, stringBuilder.length())
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(Self.commonSeps_CamelCaseUtil_t.UNDERSCORE)
        tokenizer_l.getTokensFromString(string__l, list)
        Local size:Int = list.size()
        Local word:String = ""
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            word = String(list.get(i))
            word = JR.iifS(stringValidationUtil_l.isEmpty(word), word, New StringMaker.jinit_StringMaker().appendchar(JCharacter_S.toUpperCase((word)[0])).append(((word)[1..]).ToLower()).toString())
            stringBuilder.append(word)
                i :+ 1
            Wend
        End If
        Return stringBuilder.toString()
    End Method
End Type

Type CamelCaseUtil_S
    Global jinst:CamelCaseUtil_S
    Field instance:CamelCaseUtil

    Function jc:CamelCaseUtil_S()
        If jinst = Null Then
            jinst = New CamelCaseUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CamelCaseUtil.jinit_CamelCaseUtil()
    End Method
    

    Function getInstance:CamelCaseUtil()
        Return CamelCaseUtil_S.jc().instance
    End Function
End Type

