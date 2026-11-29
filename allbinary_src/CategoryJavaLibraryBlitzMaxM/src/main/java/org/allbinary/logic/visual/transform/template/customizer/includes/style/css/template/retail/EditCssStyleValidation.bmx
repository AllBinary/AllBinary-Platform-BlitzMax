' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
' juses CssStyleValidation ValidationInterface DomNodeInterface Document Exception HashMap JBoolean Node StylesData StyleData ColorsView

Type EditCssStyleValidation Extends CssStyleValidation Implements ValidationInterface
    

    Method jinit_EditCssStyleValidation:EditCssStyleValidation()
        Self.jinit_CssStyleValidation()
        Return Self
    End Method
    

    Method jinit_EditCssStyleValidation:EditCssStyleValidation(document_l:Document)
        Self.jinit_CssStyleValidation(document_l)
        Return Self
    End Method
    

    Method jinit_EditCssStyleValidation:EditCssStyleValidation(hashMap_l:HashMap)
        Self.jinit_CssStyleValidation(hashMap_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return Super.isValid()
    End Method
    

    Method validationInfo:String()
        Return Super.validationInfo()
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(StylesData_S.getInstance().NAME)
        Local styleNode:Node = document_l.createElement(StyleData_S.getInstance().NAME)
        node_l.appendChild(styleNode)
        styleNode.appendChild(New ColorsView.jinit_ColorsView().toXmlNode(document_l))
        Local size:Int = Self.cssStyleElementVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local styleDomNodeInterface:DomNodeInterface = DomNodeInterface(Self.cssStyleElementVector.get(i))
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document_l))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type EditCssStyleValidation_S
    Global jinst:EditCssStyleValidation_S

    Function jc:EditCssStyleValidation_S()
        If jinst = Null Then
            jinst = New EditCssStyleValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

