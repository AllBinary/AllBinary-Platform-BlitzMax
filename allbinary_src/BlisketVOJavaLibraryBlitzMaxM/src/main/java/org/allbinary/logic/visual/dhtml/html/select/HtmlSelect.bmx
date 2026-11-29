' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.select
' juses HtmlTag BasicArrayList BasicArrayListD LineReader Exception StringUtil

Type HtmlSelect Extends HtmlTag
    Field END__HtmlSelect:String
    Field STARTSELECT_HtmlSelect:String
    Field ENDSELECT__HtmlSelect:String
    Field SIZE_HtmlSelect_u4:String
    Field NAME_HtmlSelect_u4:String
    Field STARTOPTION_HtmlSelect:String
    Field SELETED_HtmlSelect:String
    Field ENDOPTION_HtmlSelect:String
    Field before_HtmlSelect:String
    Field name_HtmlSelect_u0:String
    Field after_HtmlSelect:String
    Field size_HtmlSelect_u0:String
    Field selected_HtmlSelect:String
    Field options_HtmlSelect:BasicArrayList
    Field multiple_HtmlSelect:String
    Field isMultipleSelect_HtmlSelect:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlSelect()
        Self.END__HtmlSelect = ">"
        Self.STARTSELECT_HtmlSelect = "<SELECT "
        Self.ENDSELECT__HtmlSelect = "</SELECT>"
        Self.SIZE_HtmlSelect_u4 = "SIZE=~q"
        Self.NAME_HtmlSelect_u4 = "NAME=~q"
        Self.STARTOPTION_HtmlSelect = "<OPTION"
        Self.SELETED_HtmlSelect = "SELECTED"
        Self.ENDOPTION_HtmlSelect = "</OPTION>"
        Self.multiple_HtmlSelect = "multiple"
        Self.isMultipleSelect_HtmlSelect = False
    End Method
    

    Method jinit_HtmlSelect:HtmlSelect(before:String, size:String, name:String, after:String)
        Self.jinit_HtmlTag()
        Self.jfields_HtmlSelect()
        Self.before_HtmlSelect = before
        Self.size_HtmlSelect_u0 = size
        Self.name_HtmlSelect_u0 = name
        Self.after_HtmlSelect = after
        Self.options_HtmlSelect = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method addOption(key:String)
        Self.options_HtmlSelect.add(key)
    End Method
    

    Method addOptions(fileName:String)
        Try
            Local lineReader_l:LineReader = New LineReader.jinit_LineReader(fileName)
            #jl1
            While lineReader_l.hasNext()
                Local option:String = lineReader_l.next_()
                Self.addOption(option)
            Wend
        Catch e:Exception
            Self.addOption("Error")
        End Try
    End Method
    

    Method setSelected(selected:String)
        Self.selected_HtmlSelect = selected
    End Method
    

    Method isMultiple:Int()
        Return Self.isMultipleSelect_HtmlSelect
    End Method
    

    Method setMultiple(value:Int)
        Self.isMultipleSelect_HtmlSelect = value
    End Method
    

    Method getOptions:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local optionsArray:Object[] = Self.options_HtmlSelect.toArray()
        Local optionsSize:Int = optionsArray.Length
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < optionsSize
            Local value:String = String(optionsArray[i])
            If (value <> Null) And ((value).Compare(stringUtil_l.EMPTY_STRING) <> 0) Then
                result :+ Self.STARTOPTION_HtmlSelect
                result :+ Self.END__HtmlSelect
                result :+ value
                result :+ Self.ENDOPTION_HtmlSelect
            End If
                i :+ 1
            Wend
        End If
        Return result
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local attributeKeys:Object[] = Self.otherAttributes.keySet().toArray()
        Local attributeSize:Int = attributeKeys.Length
        result = Self.before_HtmlSelect
        result :+ Self.STARTSELECT_HtmlSelect
        result :+ Self.NAME_HtmlSelect_u4
        result :+ Self.name_HtmlSelect_u0
        result :+ "~q "
        result :+ Self.SIZE_HtmlSelect_u4
        result :+ Self.size_HtmlSelect_u0
        result :+ "~q "
        If 1 Then
            Local i:Int = 0
            #jl3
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
        If Self.isMultiple() Then
            result :+ (" " + Self.multiple_HtmlSelect) + " "
        End If
        result :+ Self.END__HtmlSelect
        result :+ Self.getOptions()
        result :+ Self.ENDSELECT__HtmlSelect
        result :+ Self.after_HtmlSelect
        Return result
    End Method
End Type

Type HtmlSelect_S
    Global jinst:HtmlSelect_S

    Function jc:HtmlSelect_S()
        If jinst = Null Then
            jinst = New HtmlSelect_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

