' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.table
' juses HtmlTag BasicArrayList BasicArrayListD HtmlCell StringUtil

Type HtmlRow Extends HtmlTag
    Field END__HtmlRow:String
    Field START_HtmlRow:String
    Field ENDTAG_HtmlRow:String
    Field numberOfColumns_HtmlRow:Int
    Field before_HtmlRow:String
    Field after_HtmlRow:String
    Field htmlCellsVector_HtmlRow:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlRow()
        Self.END__HtmlRow = ">"
        Self.START_HtmlRow = "<tr "
        Self.ENDTAG_HtmlRow = "</tr>"
        Self.numberOfColumns_HtmlRow = 0
    End Method
    

    Method jinit_HtmlRow:HtmlRow(before:String, after:String)
        Self.jinit_HtmlTag()
        Self.jfields_HtmlRow()
        Self.before_HtmlRow = JR.newString(before)
        Self.after_HtmlRow = JR.newString(after)
        Self.htmlCellsVector_HtmlRow = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method addCell(htmlCell_l:HtmlCell)
        Self.htmlCellsVector_HtmlRow.add(htmlCell_l)
        Self.numberOfColumns_HtmlRow :+ 1
    End Method
    

    Method getNumberOfColumns:Int()
        Return Self.numberOfColumns_HtmlRow
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local attributeKeys:Object[] = Self.otherAttributes.keySet().toArray()
        Local attributeSize:Int = attributeKeys.Length
        Local cellSize:Int = Self.htmlCellsVector_HtmlRow.size()
        result = Self.before_HtmlRow
        result :+ Self.START_HtmlRow
        result :+ " "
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
        result :+ Self.END__HtmlRow
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < cellSize
            result :+ Self.htmlCellsVector_HtmlRow.get(i).toString()
            result :+ " "
                i :+ 1
            Wend
        End If
        result :+ Self.ENDTAG_HtmlRow
        result :+ Self.after_HtmlRow
        Return result
    End Method
End Type

Type HtmlRow_S
    Global jinst:HtmlRow_S

    Function jc:HtmlRow_S()
        If jinst = Null Then
            jinst = New HtmlRow_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

