' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses BasicArrayListD BasicArrayList Node CssPropertyData CssPropertyValidationFactory ValidationInterface NodeList Exception HashMap

Type CssPropertiesValidationFactory Extends JObject
    

    Method jinit_CssPropertiesValidationFactory:CssPropertiesValidationFactory()
        Return Self
    End Method
End Type

Type CssPropertiesValidationFactory_S
    Global jinst:CssPropertiesValidationFactory_S

    Function jc:CssPropertiesValidationFactory_S()
        If jinst = Null Then
            jinst = New CssPropertiesValidationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:BasicArrayList(nodeList_l:NodeList)
        Local propertiesVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local node_l:Node = nodeList_l.item(index)
            If node_l.getNodeName().compareTo(CssPropertyData_S.getInstance().NAME) = 0 Then
                Local cssPropertyValidationInterface:ValidationInterface = ValidationInterface(CssPropertyValidationFactory_S.getInstance(node_l))
                propertiesVector.add(cssPropertyValidationInterface)
            End If
                index :+ 1
            Wend
        End If
        Return propertiesVector
    End Function
    

    Function getInstance:BasicArrayList(hashMap_l:HashMap)
        Local styles:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return styles
    End Function
End Type

