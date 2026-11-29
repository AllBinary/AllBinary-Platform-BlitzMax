' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses OSGIServiceVisitorInterface LogUtil CommonStrings OSGIServiceInterface InputAutomationRobotServiceInterface InputRobotInterface InputRobotFactory JBoolean Exception

Type InputAutomationRobotOSGIServiceVisitor Extends JObject Implements OSGIServiceVisitorInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationRobotOSGIServiceVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationRobotOSGIServiceVisitor:InputAutomationRobotOSGIServiceVisitor()
        Self.jfields_InputAutomationRobotOSGIServiceVisitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return Self.visit(OSGIServiceInterface(anyType))
    End Method
    

    Method visit:JBoolean(osgiServiceInterface_l:OSGIServiceInterface)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "visit")
            Local inputAutomationRobotServiceInterface_l:InputAutomationRobotServiceInterface = InputAutomationRobotServiceInterface(osgiServiceInterface_l)
            Local inputRobotInterfaceArray:InputRobotInterface[] = inputAutomationRobotServiceInterface_l.getInputRobotInterfaceArray()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < inputRobotInterfaceArray.Length
                Self.logUtil_t.putF("Adding: " + inputRobotInterfaceArray[index].getName(), Self, "visit")
                InputRobotFactory_S.getInstance().add(inputRobotInterfaceArray[index])
                    index :+ 1
                Wend
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "visit", e)
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type InputAutomationRobotOSGIServiceVisitor_S
    Global jinst:InputAutomationRobotOSGIServiceVisitor_S

    Function jc:InputAutomationRobotOSGIServiceVisitor_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotOSGIServiceVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

