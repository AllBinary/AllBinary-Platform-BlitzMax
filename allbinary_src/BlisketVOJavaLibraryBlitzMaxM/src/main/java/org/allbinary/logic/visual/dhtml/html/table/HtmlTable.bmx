' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.table
' juses HtmlTag BasicArrayList BasicArrayListD CommonPhoneStrings HtmlRow StringUtil

Type HtmlTable Extends HtmlTag
    Field END__HtmlTable:String
    Field START_HtmlTable:String
    Field ENDTAG_HtmlTable:String
    Field CLASS_HtmlTable:String
    Field DIRECTION_HtmlTable:String
    Field ID_HtmlTable:String
    Field LANG_HtmlTable:String
    Field UNITS_HtmlTable:String
    Field BORDER_HtmlTable_u6:String
    Field CELLPADDING_HtmlTable_u11:String
    Field CELLSPACING_HtmlTable_u11:String
    Field COLS_HtmlTable:String
    Field FLOAT__HtmlTable:String
    Field FRAME_HtmlTable:String
    Field RULES_HtmlTable:String
    Field STYLE_HtmlTable_u5:String
    Field BORDERCOLLAPSE:String
    Field numberOfColumns_HtmlTable:Int
    Field before_HtmlTable:String
    Field border_HtmlTable_u0:String
    Field cellpadding_HtmlTable_u0:String
    Field cellspacing_HtmlTable_u0:String
    Field style_HtmlTable_u0:String
    Field name_HtmlTable:String
    Field after_HtmlTable:String
    Field htmlRowsVector_HtmlTable:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlTable()
        Self.END__HtmlTable = ">"
        Self.START_HtmlTable = "<table "
        Self.ENDTAG_HtmlTable = "</table>"
        Self.CLASS_HtmlTable = "class"
        Self.DIRECTION_HtmlTable = "dir"
        Self.ID_HtmlTable = "id"
        Self.LANG_HtmlTable = "lang"
        Self.UNITS_HtmlTable = "units"
        Self.BORDER_HtmlTable_u6 = "border"
        Self.CELLPADDING_HtmlTable_u11 = "cellpadding"
        Self.CELLSPACING_HtmlTable_u11 = "cellspacing"
        Self.COLS_HtmlTable = "cols"
        Self.FLOAT__HtmlTable = "float"
        Self.FRAME_HtmlTable = "frame"
        Self.RULES_HtmlTable = "rules"
        Self.STYLE_HtmlTable_u5 = "style"
        Self.BORDERCOLLAPSE = "border-collapse: collapse"
        Self.numberOfColumns_HtmlTable = 0
    End Method
    

    Method jinit_HtmlTable:HtmlTable(before:String, cellpadding:String, cellspacing:String, after:String)
        Self.jinit_HtmlTag()
        Self.jfields_HtmlTable()
        Self.before_HtmlTable = before
        Self.cellpadding_HtmlTable_u0 = cellpadding
        Self.cellspacing_HtmlTable_u0 = cellspacing
        Self.after_HtmlTable = after
        Self.htmlRowsVector_HtmlTable = New BasicArrayListD.jinit_BasicArrayListD()
        Self.addAttribute(Self.BORDER_HtmlTable_u6, CommonPhoneStrings_S.getInstance().ZERO)
        Self.addAttribute(Self.CELLPADDING_HtmlTable_u11, Self.cellpadding_HtmlTable_u0)
        Self.addAttribute(Self.CELLSPACING_HtmlTable_u11, Self.cellspacing_HtmlTable_u0)
        Self.addAttribute(Self.STYLE_HtmlTable_u5, Self.BORDERCOLLAPSE)
        Return Self
    End Method
    

    Method addRow(htmlRow_l:HtmlRow)
        If Self.numberOfColumns_HtmlTable < htmlRow_l.getNumberOfColumns() Then
            Self.numberOfColumns_HtmlTable = htmlRow_l.getNumberOfColumns()
        End If
        Self.htmlRowsVector_HtmlTable.add(htmlRow_l)
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local attributeKeys:Object[] = Self.otherAttributes.keySet().toArray()
        result = Self.before_HtmlTable
        result :+ Self.START_HtmlTable
        result :+ " "
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < attributeKeys.Length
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
        result :+ Self.END__HtmlTable
        Local size:Int = Self.htmlRowsVector_HtmlTable.size()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            result :+ Self.htmlRowsVector_HtmlTable.get(i).toString()
            result :+ " "
                i :+ 1
            Wend
        End If
        result :+ Self.ENDTAG_HtmlTable
        result :+ Self.after_HtmlTable
        Return result
    End Method
End Type

Type HtmlTable_S
    Global jinst:HtmlTable_S

    Function jc:HtmlTable_S()
        If jinst = Null Then
            jinst = New HtmlTable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

