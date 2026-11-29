' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses AbstractInputAutomationWorker LogUtil InputAutomationActionInterface ImageComparatorConstraintsInterface MotionRectangleConstraintsInterface Exception Thread InputRobotFactory ABHashtable Set InputRobotInterface

Type TestInputAutomationActionWorker Extends AbstractInputAutomationWorker
    ' logUtil is the field of AbstractInputAutomationWorker
    Field sleep_TestInputAutomationActionWorker:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TestInputAutomationActionWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TestInputAutomationActionWorker:TestInputAutomationActionWorker(sleep:Int, inputAutomationActionInterface_l:InputAutomationActionInterface, imageComparatorConstraintsInterface_l:ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface)
        Self.jinit_AbstractInputAutomationWorker(inputAutomationActionInterface_l)
        Self.jfields_TestInputAutomationActionWorker()
        Self.logUtil_t.putF("BasicTestAttackWorder", Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.sleep_TestInputAutomationActionWorker = sleep
        Return Self
    End Method
    

    Method processBetweenWorkers()
        Thread_S.sleep(2000)
    End Method
    

    Method process()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
        Local hashtable:ABHashtable = InputRobotFactory_S.getInstance().get()
        Local set_l:Set = hashtable.keySet()
        Local inputTypeNameArray:Object[] = set_l.toArray()
        Local size:Int = inputTypeNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local inputTypeNameString:String = String(inputTypeNameArray[index])
            Local robot:InputRobotInterface = InputRobotInterface(hashtable.get(inputTypeNameString))
            If Self.sleep_TestInputAutomationActionWorker > 0 Then
                Thread_S.sleep(Self.sleep_TestInputAutomationActionWorker)
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type TestInputAutomationActionWorker_S
    Global jinst:TestInputAutomationActionWorker_S

    Function jc:TestInputAutomationActionWorker_S()
        If jinst = Null Then
            jinst = New TestInputAutomationActionWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

