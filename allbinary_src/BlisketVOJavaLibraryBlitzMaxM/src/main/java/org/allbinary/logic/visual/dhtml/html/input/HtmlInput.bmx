' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.input
' juses HtmlTag StringUtil

Type HtmlInput Extends HtmlTag
    Field END__HtmlInput:String
    Field STARTINPUT_HtmlInput:String
    Field ENDINPUT_HtmlInput:String
    Field TYPE__HtmlInput_u4:String
    Field NAME_HtmlInput_u4:String
    Field before_HtmlInput:String
    Field type__HtmlInput_u0:String
    Field name_HtmlInput_u0:String
    Field after_HtmlInput:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlInput()
        Self.END__HtmlInput = ">"
        Self.STARTINPUT_HtmlInput = "<INPUT "
        Self.ENDINPUT_HtmlInput = "</INPUT>"
        Self.TYPE__HtmlInput_u4 = "TYPE=~q"
        Self.NAME_HtmlInput_u4 = "NAME=~q"
    End Method
    

    Method jinit_HtmlInput:HtmlInput(before:String, type_:String, name:String, after:String)
        Self.jinit_HtmlTag()
        Self.jfields_HtmlInput()
        Self.before_HtmlInput = before
        Self.type__HtmlInput_u0 = type_
        Self.name_HtmlInput_u0 = name
        Self.after_HtmlInput = after
        Return Self
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local attributeKeys:Object[] = Self.otherAttributes.keySet().toArray()
        Local attributeSize:Int = attributeKeys.Length
        result = Self.before_HtmlInput
        result :+ Self.STARTINPUT_HtmlInput
        result :+ Self.TYPE__HtmlInput_u4
        result :+ Self.type__HtmlInput_u0
        result :+ "~q "
        result :+ Self.NAME_HtmlInput_u4
        result :+ Self.name_HtmlInput_u0
        result :+ "~q "
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < attributeSize
            Local key:String = String(attributeKeys[i])
            Local value:String = String(Self.otherAttributes.get(key))
            If (value <> Null) And ((value).Compare(stringUtil_l.EMPTY_STRING) <> 0) Then
                result :+ key
                result :+ "=~q"
                result :+ value
                result :+ "~q "
            End If
                i :+ 1
            Wend
        End If
        result :+ Self.END__HtmlInput
        result :+ Self.ENDINPUT_HtmlInput
        result :+ Self.after_HtmlInput
        Return result
    End Method
End Type

Type HtmlInput_S
    Global jinst:HtmlInput_S

    Function jc:HtmlInput_S()
        If jinst = Null Then
            jinst = New HtmlInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

