' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses DefaultComboBoxModel KeySingletonFactory JInteger KeyEvent

Type KeyNameDefaultComboBoxModelFactory Extends JObject
    

    Method jinit_KeyNameDefaultComboBoxModelFactory:KeyNameDefaultComboBoxModelFactory()
        Return Self
    End Method
End Type

Type KeyNameDefaultComboBoxModelFactory_S
    Global jinst:KeyNameDefaultComboBoxModelFactory_S

    Function jc:KeyNameDefaultComboBoxModelFactory_S()
        If jinst = Null Then
            jinst = New KeyNameDefaultComboBoxModelFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DefaultComboBoxModel()
        Local defaultComboBoxModel_l:DefaultComboBoxModel = New DefaultComboBoxModel.jinit_DefaultComboBoxModel()
        Local keyArray:JInteger[] = KeySingletonFactory_S.getArray()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < keyArray.Length
            Local keyAsString:String = KeyEvent_S.getKeyText(keyArray[index])
            defaultComboBoxModel_l.addElement(keyAsString)
                index :+ 1
            Wend
        End If
        Return defaultComboBoxModel_l
    End Function
End Type

