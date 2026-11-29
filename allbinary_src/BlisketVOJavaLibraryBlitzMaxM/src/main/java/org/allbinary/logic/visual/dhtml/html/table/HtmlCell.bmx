' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.html.table
' juses HtmlTag StringUtil

Type HtmlCell Extends HtmlTag
    Field END__HtmlCell:String
    Field START_HtmlCell:String
    Field ENDTAG_HtmlCell:String
    Field HEIGHT_HtmlCell_u6:String
    Field WIDTH_HtmlCell_u5:String
    Field height_HtmlCell_u0:String
    Field width_HtmlCell_u0:String
    Field before_HtmlCell:String
    Field body_HtmlCell:String
    Field after_HtmlCell:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HtmlCell()
        Self.END__HtmlCell = ">"
        Self.START_HtmlCell = "<td "
        Self.ENDTAG_HtmlCell = "</td>"
        Self.HEIGHT_HtmlCell_u6 = "height"
        Self.WIDTH_HtmlCell_u5 = "width"
    End Method
    

    Method jinit_HtmlCell:HtmlCell(before:String, width:String, height:String, after:String)
        Self.jinit_HtmlTag()
        Self.jfields_HtmlCell()
        Self.before_HtmlCell = JR.newString(before)
        Self.after_HtmlCell = JR.newString(after)
        Self.height_HtmlCell_u0 = JR.newString(height)
        Self.width_HtmlCell_u0 = JR.newString(width)
        Self.addAttribute(Self.HEIGHT_HtmlCell_u6, Self.height_HtmlCell_u0)
        Self.addAttribute(Self.WIDTH_HtmlCell_u5, Self.width_HtmlCell_u0)
        Return Self
    End Method
    

    Method addText(body:String)
        Self.body_HtmlCell = body
    End Method
    

    Method toString:String()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local result:String = stringUtil_l.EMPTY_STRING
        Local attributeKeys:Object[] = Self.otherAttributes.keySet().toArray()
        Local attributeSize:Int = attributeKeys.Length
        result = Self.before_HtmlCell
        result :+ Self.START_HtmlCell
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
        result :+ Self.END__HtmlCell
        result :+ Self.body_HtmlCell
        result :+ Self.ENDTAG_HtmlCell
        result :+ Self.after_HtmlCell
        Return result
    End Method
End Type

Type HtmlCell_S
    Global jinst:HtmlCell_S

    Function jc:HtmlCell_S()
        If jinst = Null Then
            jinst = New HtmlCell_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

