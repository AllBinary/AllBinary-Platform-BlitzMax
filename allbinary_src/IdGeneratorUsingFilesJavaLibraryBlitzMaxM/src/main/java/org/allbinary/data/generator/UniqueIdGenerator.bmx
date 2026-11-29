' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses IdGeneratorInterface LogUtil AbFile DataOutputStreamFactory AbDataOutputStream LogConfigTypes LogConfigTypeFactory CommonStrings Exception AbDataInputStream StreamUtil AbFileInputStream AbFileOutputStream JLong IOException

Type UniqueIdGenerator Extends JObject Implements IdGeneratorInterface
    Field logUtil_t:LogUtil
    Field newFile_UniqueIdGenerator:AbFile
    Field id_UniqueIdGenerator:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UniqueIdGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.id_UniqueIdGenerator = 0:Long
    End Method
    

    Method jinit_UniqueIdGenerator:UniqueIdGenerator()
        Self.jfields_UniqueIdGenerator()
        Return Self
    End Method
    

    Method initialize(value:Int)
        Try
            Self.newFile_UniqueIdGenerator.createNewFile()
            Local idData:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(Self.newFile_UniqueIdGenerator)
            idData.writeLong(value)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "initialize", e)
            End If
        End Try
    End Method
    

    Method setFile(filePathName:String, name:String)
        Self.newFile_UniqueIdGenerator = AbFile_S.createAbFile(filePathName)
    End Method
    

    Method getNext:String()
        Local idData:AbDataInputStream = Null
        Local idOutData:AbDataOutputStream = Null
        Try
            Local idFile:AbFileInputStream = AbFileInputStream_S.createFromAbFile(Self.newFile_UniqueIdGenerator)
            idData = New AbDataInputStream.jinit_AbDataInputStream(idFile)
            Self.id_UniqueIdGenerator = idData.readLong()
            Local idOutFile:AbFileOutputStream = AbFileOutputStream_S.createFromAbFile(Self.newFile_UniqueIdGenerator)
            idOutData = New AbDataOutputStream.jinit_AbDataOutputStream(idOutFile)
            idOutData.writeLong(Self.id_UniqueIdGenerator + 1:Long)
            Local idLong:JLong = New JLong.jinit_JLong(Self.id_UniqueIdGenerator)
            Return idLong.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().IDLOGGING) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getNext", e)
            End If
            Return "Error"
        Finally
            StreamUtil_S.getInstance().close(idData)
            StreamUtil_S.getInstance().close(idOutData)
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

