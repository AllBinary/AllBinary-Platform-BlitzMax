' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital.event
' juses CapitalEventHandler Group

Type CapitalEventHandlerFactory Extends JObject

    Method jinit_CapitalEventHandlerFactory:CapitalEventHandlerFactory()
        Return Self
    End Method
End Type

Type CapitalEventHandlerFactory_S
    Global jinst:CapitalEventHandlerFactory_S
    Field capitalEventHandlerArray:CapitalEventHandler[]

    Function jc:CapitalEventHandlerFactory_S()
        If jinst = Null Then
            jinst = New CapitalEventHandlerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.capitalEventHandlerArray = New CapitalEventHandler[10]
        If 1 Then
        If 1 Then
            Local index:Int = CapitalEventHandlerFactory_S.jc().capitalEventHandlerArray.Length - 1
            #jl1
            While index >= 0
            CapitalEventHandlerFactory_S.jc().capitalEventHandlerArray[index] = New CapitalEventHandler.jinit_CapitalEventHandler()
                index :- 1
            Wend
        End If
        End If
    End Method
    
    

    Function getInstance:CapitalEventHandler(groupInterface:Group)
        Local groupId:Int = groupInterface.getGroupId()
        Return CapitalEventHandlerFactory_S.jc().capitalEventHandlerArray[groupId]
    End Function
    

    Function removeAll()
        If 1 Then
            Local index:Int = CapitalEventHandlerFactory_S.jc().capitalEventHandlerArray.Length - 1
            #jl2
            While index >= 0
            CapitalEventHandlerFactory_S.jc().capitalEventHandlerArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Function
End Type

