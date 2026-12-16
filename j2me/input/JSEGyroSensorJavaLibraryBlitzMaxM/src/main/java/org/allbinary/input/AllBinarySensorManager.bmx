' Generated Code Do Not Modify
' package org.allbinary.input
' juses NullUtil BasicArrayListD BasicArrayList

Type AllBinarySensorManager Extends JObject
    Field ORIENTATION_SENSOR_INPUT:String
    Field ORIENTATION_TYPE:String
    Field list_AllBinarySensorManager_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinarySensorManager()
        Self.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input"
        Self.ORIENTATION_TYPE = "Orientation Type"
        Self.list_AllBinarySensorManager_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AllBinarySensorManager:AllBinarySensorManager()
        Self.jfields_AllBinarySensorManager()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method getSensorNamesList:BasicArrayList()
        Return Self.list_AllBinarySensorManager_t
    End Method
    

    Method shutdown()
    End Method
End Type

Type AllBinarySensorManager_S
    Global jinst:AllBinarySensorManager_S
    Field instance:Object

    Function jc:AllBinarySensorManager_S()
        If jinst = Null Then
            jinst = New AllBinarySensorManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:AllBinarySensorManager()
        If AllBinarySensorManager_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            AllBinarySensorManager_S.jc().instance = New AllBinarySensorManager.jinit_AllBinarySensorManager()
        End If
        Return AllBinarySensorManager(AllBinarySensorManager_S.jc().instance)
    End Function
End Type

