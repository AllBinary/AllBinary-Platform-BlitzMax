' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LogUtil StringMaker AnalogLocationInputFactory

Type LocalPlayerInputIdFactory Extends JObject
    Field logUtil_t:LogUtil
    Field MAX_NUMBER_OF_PLAYERS:Int
    Field MAX_FAST_DEVICEID_LocalPlayerInputIdFactory:Int
    Field deviceIdToplayerId_LocalPlayerInputIdFactory:Int[]
    Field playerIdToDeviceId_LocalPlayerInputIdFactory:Int[]
    Field playersInPlay_LocalPlayerInputIdFactory:Int[]
    Field totalDevicesMapped_LocalPlayerInputIdFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LocalPlayerInputIdFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.MAX_NUMBER_OF_PLAYERS = 6
        Self.MAX_FAST_DEVICEID_LocalPlayerInputIdFactory = 65
        Self.deviceIdToplayerId_LocalPlayerInputIdFactory = New Int[Self.MAX_FAST_DEVICEID_LocalPlayerInputIdFactory]
        Self.playerIdToDeviceId_LocalPlayerInputIdFactory = New Int[Self.MAX_NUMBER_OF_PLAYERS]
        Self.playersInPlay_LocalPlayerInputIdFactory = New Int[Self.MAX_NUMBER_OF_PLAYERS]
        Self.totalDevicesMapped_LocalPlayerInputIdFactory = 0
    End Method
    

    Method jinit_LocalPlayerInputIdFactory:LocalPlayerInputIdFactory()
        Self.jfields_LocalPlayerInputIdFactory()
        If 1 Then
            Local index:Int = Self.deviceIdToplayerId_LocalPlayerInputIdFactory.Length - 1
            #jl1
            While index >= 0
            Self.deviceIdToplayerId_LocalPlayerInputIdFactory[index] = -1
                index :- 1
            Wend
        End If
        Return Self
    End Method
    

    Method getDeviceId:Int(playerInputId:Int)
        Return Self.playerIdToDeviceId_LocalPlayerInputIdFactory[playerInputId]
    End Method
    

    Method getPlayerForDevice:Int(deviceId:Int)
        Local index:Int = 0
        If deviceId < Self.MAX_FAST_DEVICEID_LocalPlayerInputIdFactory Then
            Local playerInputId:Int = Self.deviceIdToplayerId_LocalPlayerInputIdFactory[deviceId]
            If playerInputId <> -1 Then
                Return playerInputId
            End If
        Else
            
            index = Self.totalDevicesMapped_LocalPlayerInputIdFactory - 1
            #jl2
            While index >= 0
                If Self.playerIdToDeviceId_LocalPlayerInputIdFactory[index] = deviceId Then
                    Return index
                End If
                index :- 1
            Wend
        End If
        index = Self.totalDevicesMapped_LocalPlayerInputIdFactory
        If deviceId < Self.MAX_FAST_DEVICEID_LocalPlayerInputIdFactory Then
            Self.deviceIdToplayerId_LocalPlayerInputIdFactory[deviceId] = index
        Else
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Added DeviceId: ").appendint(deviceId).append(" beyond fast Id list").toString(), Self, "getPlayerForDevice")
        End If
        Self.playerIdToDeviceId_LocalPlayerInputIdFactory[index] = deviceId
        AnalogLocationInputFactory_S.getInstance().addPlayer(Self.totalDevicesMapped_LocalPlayerInputIdFactory)
        Self.totalDevicesMapped_LocalPlayerInputIdFactory :+ 1
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Added DeviceId: ").appendint(deviceId).append(" at: ").appendint(index).append(" Total: ").appendint(Self.totalDevicesMapped_LocalPlayerInputIdFactory).toString(), Self, "getPlayerForDevice")
        Return index
    End Method
    

    Method getTotalDevicesInPlay:Int()
        Local total:Int = 0
        If 1 Then
            Local index:Int = Self.totalDevicesMapped_LocalPlayerInputIdFactory - 1
            #jl3
            While index >= 0
            If Self.playersInPlay_LocalPlayerInputIdFactory[index] = True Then
                total :+ 1
            End If
                index :- 1
            Wend
        End If
        Return total
    End Method
    

    Method isPlayerInPlay:Int(playerInputId:Int)
        Return Self.playersInPlay_LocalPlayerInputIdFactory[playerInputId]
    End Method
    

    Method setPlayerInPlay(playerInputId:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Setting PlayerInPlay with playerInputId: ").appendint(playerInputId).toString(), Self, "setPlayerInPlay")
        Self.playersInPlay_LocalPlayerInputIdFactory[playerInputId] = True
    End Method
    

    Method setPlayerOutOfPlay(playerInputId:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Setting PlayerOutOfPlay with playerInputId: ").appendint(playerInputId).toString(), Self, "setPlayerOutOfPlay")
        Self.playersInPlay_LocalPlayerInputIdFactory[playerInputId] = False
    End Method
    

    Method getPlayersInPlay:Int[]()
        Return Self.playersInPlay_LocalPlayerInputIdFactory
    End Method
End Type

Type LocalPlayerInputIdFactory_S
    Global jinst:LocalPlayerInputIdFactory_S
    Field instance:LocalPlayerInputIdFactory

    Function jc:LocalPlayerInputIdFactory_S()
        If jinst = Null Then
            jinst = New LocalPlayerInputIdFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LocalPlayerInputIdFactory.jinit_LocalPlayerInputIdFactory()
    End Method
    

    Function getInstance:LocalPlayerInputIdFactory()
        Return LocalPlayerInputIdFactory_S.jc().instance
    End Function
End Type

