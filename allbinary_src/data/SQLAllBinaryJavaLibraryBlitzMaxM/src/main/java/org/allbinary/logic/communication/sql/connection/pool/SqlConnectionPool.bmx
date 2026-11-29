' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql.connection.pool
' juses LogUtil StdUtil HashMap BasicArrayList StringMaker Connection LogConfigTypes LogConfigTypeFactory DriverManager BasicArrayListD SQLException

Type SqlConnectionPool Extends JObject
    Field logUtil_t:LogUtil
    Field stdUtil_t:StdUtil
    Field connectionHashMap_SqlConnectionPool:HashMap
    Field FIRST_NEW_CONNECTION_CREATED_SqlConnectionPool:String
    Field FIRST_SqlConnectionPool:String
    Field NEW_CONNECTION_FOR_SqlConnectionPool:String
    Field CREATED_SqlConnectionPool:String
    Field NUMBER_OF_SQL_CONNECTIONS_FOR_SqlConnectionPool:String
    Field NUMBER_OF_SQL_CONNECTION_VECTORS_SqlConnectionPool:String
    Field IS_SqlConnectionPool:String
    Field CONNECTION_ALLREADY_CLOSED_SqlConnectionPool:String
    Field METHOD_GET_SqlConnectionPool:String
    Field METHOD_ADD_SqlConnectionPool:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SqlConnectionPool()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stdUtil_t = StdUtil_S.getInstance()
        Self.connectionHashMap_SqlConnectionPool = Null
        Self.FIRST_NEW_CONNECTION_CREATED_SqlConnectionPool = "First New Connection Created: "
        Self.FIRST_SqlConnectionPool = "First "
        Self.NEW_CONNECTION_FOR_SqlConnectionPool = "New Connection For "
        Self.CREATED_SqlConnectionPool = " Created"
        Self.NUMBER_OF_SQL_CONNECTIONS_FOR_SqlConnectionPool = "Number Of Sql Connections for: "
        Self.NUMBER_OF_SQL_CONNECTION_VECTORS_SqlConnectionPool = "Number Of Sql Connection Vectors: "
        Self.IS_SqlConnectionPool = " is "
        Self.CONNECTION_ALLREADY_CLOSED_SqlConnectionPool = "Connection AllReady Closed"
        Self.METHOD_GET_SqlConnectionPool = "get()"
        Self.METHOD_ADD_SqlConnectionPool = "add()"
    End Method
    

    Method jinit_SqlConnectionPool:SqlConnectionPool()
        Self.jfields_SqlConnectionPool()
        Return Self
    End Method
    

    Method get:Connection(url:String)
        If Self.connectionHashMap_SqlConnectionPool = Null Then
            Self.connectionHashMap_SqlConnectionPool = Self.stdUtil_t.createHashMap()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
                Self.logUtil_t.putF(Self.FIRST_NEW_CONNECTION_CREATED_SqlConnectionPool + url, Self, Self.METHOD_GET_SqlConnectionPool)
            End If
            Return DriverManager_S.getConnection(url)
        Else
            Local connectionVector:BasicArrayList = BasicArrayList(Self.connectionHashMap_SqlConnectionPool.get(url))
            If connectionVector = Null Then
                connectionVector = New BasicArrayListD.jinit_BasicArrayListD()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(Self.FIRST_SqlConnectionPool)
                    stringBuffer.append(Self.NEW_CONNECTION_FOR_SqlConnectionPool)
                    stringBuffer.append(url)
                    stringBuffer.append(Self.CREATED_SqlConnectionPool)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_SqlConnectionPool)
                End If
                Return DriverManager_S.getConnection(url)
            ElseIf connectionVector.size() = 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.NEW_CONNECTION_FOR_SqlConnectionPool).append(url).append(Self.CREATED_SqlConnectionPool).toString(), Self, Self.METHOD_GET_SqlConnectionPool)
                End If
                Return DriverManager_S.getConnection(url)
            Else
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                Local size:Int = connectionVector.size()
                If 1 Then
                    Local i:Int = 0
                    #jl1
                    While i < size
                    Local sqlConnection:Connection = Connection(connectionVector.get(i))
                    If (Not sqlConnection.isClosed()) Then
                        connectionVector.remove(sqlConnection)
                        Self.connectionHashMap_SqlConnectionPool.put(url, connectionVector)
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
                            stringBuffer.delete_(0, stringBuffer.length())
                            stringBuffer.append(Self.NUMBER_OF_SQL_CONNECTIONS_FOR_SqlConnectionPool)
                            stringBuffer.append(url)
                            stringBuffer.append(Self.IS_SqlConnectionPool)
                            stringBuffer.appendint(connectionVector.size())
                            Self.logUtil_t.putF(Self.NUMBER_OF_SQL_CONNECTION_VECTORS_SqlConnectionPool + String(Self.connectionHashMap_SqlConnectionPool.size()), Self, Self.METHOD_GET_SqlConnectionPool)
                            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_SqlConnectionPool)
                        End If
                        Return Connection(sqlConnection)
                    End If
                        i :+ 1
                    Wend
                End If
            End If
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.NEW_CONNECTION_FOR_SqlConnectionPool)
            stringBuffer.append(url)
            stringBuffer.append(Self.CREATED_SqlConnectionPool)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_SqlConnectionPool)
        End If
        Return DriverManager_S.getConnection(url)
    End Method
    

    Method add(url:String, sqlConnection:Connection)
        If (Not sqlConnection.isClosed()) Then
            Local connectionVector:BasicArrayList
            If Self.connectionHashMap_SqlConnectionPool = Null Then
                Self.connectionHashMap_SqlConnectionPool = Self.stdUtil_t.createHashMap()
                connectionVector = New BasicArrayListD.jinit_BasicArrayListD()
                connectionVector.add(sqlConnection)
            Else
                connectionVector = BasicArrayList(Self.connectionHashMap_SqlConnectionPool.get(url))
                If connectionVector = Null Then
                    connectionVector = New BasicArrayListD.jinit_BasicArrayListD()
                End If
                connectionVector.add(sqlConnection)
                Self.connectionHashMap_SqlConnectionPool.put(url, connectionVector)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(Self.NUMBER_OF_SQL_CONNECTIONS_FOR_SqlConnectionPool)
                stringBuffer.append(url)
                stringBuffer.append(Self.IS_SqlConnectionPool)
                stringBuffer.appendint(connectionVector.size())
                Self.logUtil_t.putF(Self.NUMBER_OF_SQL_CONNECTION_VECTORS_SqlConnectionPool + String(Self.connectionHashMap_SqlConnectionPool.size()), Self, Self.METHOD_ADD_SqlConnectionPool)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_ADD_SqlConnectionPool)
            End If
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGPOOL) Then
            Self.logUtil_t.putF(Self.CONNECTION_ALLREADY_CLOSED_SqlConnectionPool, Self, Self.METHOD_ADD_SqlConnectionPool)
        End If
    End Method
End Type

Type SqlConnectionPool_S
    Global jinst:SqlConnectionPool_S
    Field instance:SqlConnectionPool

    Function jc:SqlConnectionPool_S()
        If jinst = Null Then
            jinst = New SqlConnectionPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SqlConnectionPool.jinit_SqlConnectionPool()
    End Method
    

    Function getInstance:SqlConnectionPool()
        Return SqlConnectionPool_S.jc().instance
    End Function
End Type

