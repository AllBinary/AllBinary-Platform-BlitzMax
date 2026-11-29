' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses Validation DomNodeInterface BasicArrayList BasicArrayListD Node Exception HashMap JBoolean Document ThemesData

Type ThemesValidation Extends Validation Implements DomNodeInterface
    Field themeVector_ThemesValidation:BasicArrayList
    

    Method jinit_ThemesValidation:ThemesValidation()
        Self.jinit_Validation()
        Self.themeVector_ThemesValidation = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method jinit_ThemesValidation:ThemesValidation(node_l:Node)
        Self.jinit_Validation()
        Return Self
    End Method
    

    Method jinit_ThemesValidation:ThemesValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method validationInfo:String()
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(ThemesData_S.getInstance().NAME)
        Local size:Int = Self.themeVector_ThemesValidation.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local themeDomNodeInterface:DomNodeInterface = DomNodeInterface(Self.themeVector_ThemesValidation.get(i))
            node_l.appendChild(themeDomNodeInterface.toXmlNode(document_l))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type ThemesValidation_S
    Global jinst:ThemesValidation_S

    Function jc:ThemesValidation_S()
        If jinst = Null Then
            jinst = New ThemesValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

