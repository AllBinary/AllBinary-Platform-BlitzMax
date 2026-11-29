' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css
' juses BasicArrayListD BasicArrayList Node ValidationInterface CssElementValidationFactory Exception HashMap

Type CssElementsValidationFactory Extends JObject
    

    Method jinit_CssElementsValidationFactory:CssElementsValidationFactory()
        Return Self
    End Method
End Type

Type CssElementsValidationFactory_S
    Global jinst:CssElementsValidationFactory_S

    Function jc:CssElementsValidationFactory_S()
        If jinst = Null Then
            jinst = New CssElementsValidationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:BasicArrayList(cssElementStyleNodeList:BasicArrayList)
        Local styles:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = cssElementStyleNodeList.size()
        Local cssElementStyleNode:Node
        Local cssValidationInterface:ValidationInterface
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            cssElementStyleNode = Node(cssElementStyleNodeList.get(index))
            cssValidationInterface = ValidationInterface(CssElementValidationFactory_S.getInstance(cssElementStyleNode))
            styles.add(cssValidationInterface)
                index :+ 1
            Wend
        End If
        Return styles
    End Function
    

    Function getInstance:BasicArrayList(hashMap_l:HashMap)
        Local styles:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Return styles
    End Function
End Type

