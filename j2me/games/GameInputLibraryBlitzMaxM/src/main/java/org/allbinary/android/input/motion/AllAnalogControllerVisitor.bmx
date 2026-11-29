' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AnalogControllerVisitor AnalogLocationInputFactory BasicArrayList AnalogLocationInput AllBinaryLayerManager AnalogLocationInputProcessor

Type AllAnalogControllerVisitor Extends AnalogControllerVisitor

    Method jinit_AllAnalogControllerVisitor:AllAnalogControllerVisitor()
        Self.jinit_AnalogControllerVisitor()
        Return Self
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, analogLocationInputProcessor_l:AnalogLocationInputProcessor)
        Local analogLocationInputList:BasicArrayList = AnalogLocationInputFactory_S.getInstance().getList()
        Local analogLocationInput_l:AnalogLocationInput
        If 1 Then
            Local index:Int = analogLocationInputList.size() - 1
            #jl1
            While index >= 0
            analogLocationInput_l = AnalogLocationInput(analogLocationInputList.get(index))
            analogLocationInputProcessor_l.process(allbinaryLayerManager_l, analogLocationInput_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type AllAnalogControllerVisitor_S
    Global jinst:AllAnalogControllerVisitor_S

    Function jc:AllAnalogControllerVisitor_S()
        If jinst = Null Then
            jinst = New AllAnalogControllerVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

