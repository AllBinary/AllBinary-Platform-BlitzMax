' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses StringUtils AbPathData AbPath NamedNodeMap CategoryData Attr DomSearchHelper Node DomNodeHelper StringUtil

Type CategoryUtil Extends JObject
    

    Method jinit_CategoryUtil:CategoryUtil()
        Return Self
    End Method
End Type

Type CategoryUtil_S
    Global jinst:CategoryUtil_S

    Function jc:CategoryUtil_S()
        If jinst = Null Then
            jinst = New CategoryUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getPathLevel:Int(categoryPath:AbPath)
        Local count:Int = StringUtils_S.countMatches(categoryPath.toString(), AbPathData_S.getInstance().SEPARATOR)
        Return count
    End Function
    

    Function getNameFromNode:String(node_l:Node)
        Local attributes:NamedNodeMap = node_l.getAttributes()
        Local attrNode:Attr = Attr(attributes.getNamedItem(CategoryData_S.getInstance().LABEL))
        If attrNode <> Null Then
            Return attrNode.getValue()
        Else
            Local labelNode:Node = DomSearchHelper_S.getNodeNoThrow(CategoryData_S.getInstance().LABEL, node_l.getChildNodes())
            If labelNode <> Null Then
                Return DomNodeHelper_S.getTextNodeValue(labelNode)
            End If
        End If
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Function
End Type

