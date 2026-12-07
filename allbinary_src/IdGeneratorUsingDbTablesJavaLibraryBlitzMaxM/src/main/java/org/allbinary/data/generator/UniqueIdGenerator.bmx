' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses IdGeneratorInterface LogUtil IdGeneratorEntity IdGeneratorEntityFactory BasicArrayListD BasicArrayList JLong LogConfigTypes LogConfigTypeFactory CommonStrings Exception IOException

Type UniqueIdGenerator Extends JObject Implements IdGeneratorInterface
    Field logUtil_t:LogUtil
    Field idGeneratorEntity_UniqueIdGenerator_t:IdGeneratorEntity
    Field name_UniqueIdGenerator:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UniqueIdGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UniqueIdGenerator:UniqueIdGenerator()
        Self.jfields_UniqueIdGenerator()
        Self.idGeneratorEntity_UniqueIdGenerator_t = jcast_UniqueIdGenerator_idgeneratorentity(IdGeneratorEntityFactory_S.getInstance())
        Return Self
    End Method
    

    Method initialize(value:Int)
        Try
            Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            vector.add(Self.name_UniqueIdGenerator)
            vector.add(JLong_S.valueOf(value))
            Self.idGeneratorEntity_UniqueIdGenerator_t.insert(vector)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "initialize", e)
            End If
        End Try
    End Method
    

    Method setFile(filePathName:String, name:String)
        Self.name_UniqueIdGenerator = name
    End Method
    

    Method getNext:String()
        Try
            Local idLong:JLong = Self.idGeneratorEntity_UniqueIdGenerator_t.get(Self.name_UniqueIdGenerator)
            Local newValue:JLong = JLong_S.valueOf(idLong.longValue() + 1:Long)
            Self.idGeneratorEntity_UniqueIdGenerator_t.update(Self.name_UniqueIdGenerator, newValue)
            Return idLong.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getNext", e)
            End If
            Return "Error"
        End Try
        Return ""
    End Method
End Type

Type UniqueIdGenerator_S
    Global jinst:UniqueIdGenerator_S
    Field EXT:String

    Function jc:UniqueIdGenerator_S()
        If jinst = Null Then
            jinst = New UniqueIdGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.EXT = ".unq"
    End Method
End Type

Function jcast_UniqueIdGenerator_idgeneratorentity:IdGeneratorEntity(o:Object)
    Return IdGeneratorEntity(o)
End Function

