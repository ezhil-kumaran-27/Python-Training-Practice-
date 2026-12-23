use TMS_DB;
go

BEGIN TRY

    BEGIN TRANSACTION;
 
    -- Step 1: Reserve one seat only if a seat is available

    UPDATE Batch

    SET Available_Seats = Available_Seats - 1

    WHERE Batch_ID = 101

      AND Available_Seats > 0;
 
    IF @@ROWCOUNT = 0

        THROW 50001, 'No seats available in this batch.', 1;
 
    -- Step 2: Insert enrollment

    INSERT INTO Enrollment

    (   

	    Enrollment_ID,

        Learner_ID,

        Course_ID,

        Batch_ID,

        Enrollment_Date

    )

    VALUES

    (   

	    6,

        106,

        1,

        1,

        GETDATE()

    );
 
    COMMIT TRANSACTION;
 
    PRINT 'Enrollment successful.';
 
END TRY

BEGIN CATCH
 
    IF @@TRANCOUNT > 0

        ROLLBACK TRANSACTION;
 
    PRINT 'Enrollment failed. Transaction rolled back.';

    PRINT ERROR_MESSAGE();
 
END CATCH;
 