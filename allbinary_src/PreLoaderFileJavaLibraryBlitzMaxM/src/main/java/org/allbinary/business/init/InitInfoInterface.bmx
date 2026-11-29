' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses AbPath Exception

Interface InitInfoInterface
    Method isTesting:Int()
    Method getTesting:String()
    Method getTestHtmlPath:String()
    Method getMainPath:String()
    Method setTesting(value:String)
    Method setTestHtmlPath(value:AbPath)
    Method setMainPath(value:AbPath)
    Method isTestingValid:Int(testing:String)
    Method isTestHtmlPathValid:Int(value:AbPath)
    Method isMainPathValid:Int(value:AbPath)
End Interface

Type InitInfoInterface_S
    Global jinst:InitInfoInterface_S

    Function jc:InitInfoInterface_S()
        If jinst = Null Then
            jinst = New InitInfoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

