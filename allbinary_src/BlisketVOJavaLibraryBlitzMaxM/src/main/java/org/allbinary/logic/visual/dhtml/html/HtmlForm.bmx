' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html
' juses BasicArrayList BasicArrayListD HtmlInput HtmlTable StringUtil

Type HtmlForm Extends JObject
    Field FORMBEGIN_HtmlForm:String
    Field END__HtmlForm:String
    Field FORMEND_HtmlForm:String
    Field ACTION_HtmlForm_u6:String
    Field GET_HtmlForm:String
    Field POST_HtmlForm:String
    Field METHODS_HtmlForm:String[]
    Field METHOD__HtmlForm_u6:String
    Field method__HtmlForm_u0:String
    Field action_HtmlForm_u0:String
    Field inputs:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlForm()
        Self.FORMBEGIN_HtmlForm = "<form "
        Self.END__HtmlForm = ">"
        Self.FORMEND_HtmlForm = "</form>"
        Self.ACTION_HtmlForm_u6 = "ACTION=~q"
        Self.GET_HtmlForm = "GET~q"
        Self.POST_HtmlForm = "POST~q"
        Self.METHODS_HtmlForm = [String(Self.GET_HtmlForm), String(Self.POST_HtmlForm)]
        Self.METHOD__HtmlForm_u6 = "METHOD=~q"
    End Method
    

    Method jinit_HtmlForm:HtmlForm(action:String)
        Self.jfields_HtmlForm()
        Self.action_HtmlForm_u0 = action
        Self.inputs = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method setPost()
        Self.method__HtmlForm_u0 = Self.POST_HtmlForm
    End Method
    

    Method setGet()
        Self.method__HtmlForm_u0 = Self.GET_HtmlForm
    End Method
    

    Method addInput(htmlInput_l:HtmlInput)
        Self.inputs.add(htmlInput_l)
    End Method
    

    Method addTable(htmlTable_l:HtmlTable)
        Self.inputs.add(htmlTable_l)
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local inputArray:Object[] = Self.inputs.toArray()
        Local inputSize:Int = inputArray.Length
        result = Self.FORMBEGIN_HtmlForm
        result :+ Self.METHOD__HtmlForm_u6
        result :+ Self.method__HtmlForm_u0
        result :+ "~q "
        result :+ Self.ACTION_HtmlForm_u6
        result :+ Self.action_HtmlForm_u0
        result :+ "~q "
        result :+ Self.END__HtmlForm
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < inputSize
            result :+ inputArray[i].toString()
            result :+ " "
                i :+ 1
            Wend
        End If
        result :+ Self.FORMEND_HtmlForm
        Return result
    End Method
End Type

Type HtmlForm_S
    Global jinst:HtmlForm_S

    Function jc:HtmlForm_S()
        If jinst = Null Then
            jinst = New HtmlForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

