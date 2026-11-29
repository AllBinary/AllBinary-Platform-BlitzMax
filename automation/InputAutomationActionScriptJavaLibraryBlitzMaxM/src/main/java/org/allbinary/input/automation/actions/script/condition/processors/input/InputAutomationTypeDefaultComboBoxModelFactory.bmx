' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses DefaultComboBoxModel InputRobotFactory Set Exception

Type InputAutomationTypeDefaultComboBoxModelFactory Extends JObject
    

    Method jinit_InputAutomationTypeDefaultComboBoxModelFactory:InputAutomationTypeDefaultComboBoxModelFactory()
        Return Self
    End Method
End Type

Type InputAutomationTypeDefaultComboBoxModelFactory_S
    Global jinst:InputAutomationTypeDefaultComboBoxModelFactory_S

    Function jc:InputAutomationTypeDefaultComboBoxModelFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationTypeDefaultComboBoxModelFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DefaultComboBoxModel()
        Local defaultComboBoxModel_l:DefaultComboBoxModel = New DefaultComboBoxModel.jinit_DefaultComboBoxModel()
        Local set_l:Set = InputRobotFactory_S.getInstance().get().keySet()
        Local nameArray:Object[] = set_l.toArray()
        Local size:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            defaultComboBoxModel_l.addElement(String(nameArray[index]))
                index :+ 1
            Wend
        End If
        Return defaultComboBoxModel_l
    End Function
End Type

