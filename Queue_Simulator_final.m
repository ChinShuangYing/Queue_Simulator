function Queue_Simulator = x();

x = input ( 'Select type of generator (LCG / Uniform / No) :','s');


    switch lower(x)  
        case 'lcg'
            
            %Generate Table for 3 counter
            Range_C1 =[15,20,25,15,15,10];
            Service_Time_C1 = [5,6,7,8,9,10]; 
            
            Range_C2 =[15,20,25,15,15,10];
            Service_Time_C2 = [6,7,8,9,10,11];
            
            Range_C3 =[10,10,20,20,40];
            Service_Time_C3 = [1,2,3,4,5];
           
            %[rows, cols] = size(Range);
            
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
            disp('Counter 1')
            disp('Service_time   Probability   CDF    Range') 
                            for  i = 1 : length(Range_C1)
                                
                                
                                p = Range_C1(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C1(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C1(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;
                            
            fprintf('\n')                
            disp('Counter 2')
            disp('Service_time   Probability   CDF    Range')
                            for  i = 1 : length(Range_C2)
                                
                                
                               p = Range_C1(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C2(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C1(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
            fprintf('\n')            
            disp('Counter 3')
            disp('Service_time   Probability   CDF    Range')
                            for  i = 1 : length(Range_C3)
                                
                                
                                p = Range_C3(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C3(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C3(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;             
                            
            fprintf('\n')            
            %disp('Inter-arrival Time')
            disp('Inter-arrival Time   Probability   CDF    Range')
                        Range_IT = [18,24,26,22,10];
              Inter_arrival_Time= [1,2,3,4,5];
                for(i=1 : length(Inter_arrival_Time))
                    
                                p = Range_IT(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_IT(i);
                                
                                fprintf('%10.0d\t%18.2f\t%9.2f\t%4d-%d\n', Inter_arrival_Time(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;  
                end 
                
               
             fprintf('\n')  
             %initailise
             n=0;
             cdf=0;
             range = 0;  
             
             %input default is integer
             y = input ( 'Please input the number Of customer :');
                
             %Array_lcg = [];
             Array_AT = lcgAT(y);
             i =1;
             %disp(Array_AT);
             %disp(Array_AT(1));
             
             for i = 1 : y
                    fprintf('%s\t%2d\t%s\t%2d%s\n', 'Customer', i, 'arrives at minute', Array_AT(i), '.')
                end
                %disp(Array_AT);
                                 
             fprintf('\n')
             
             disp(' n   RN for Inter-arrival time   Inter-arrival time    Arrival time    Number of item aquired')
             
             %First customer
                     n = 1;
                     RN_AT = '-';
                     
                     %disp(RN_AT);
                     Inter_Arrival_Time = 0;
                     Arrival_time = 0;
                     Array_AT(1) = Arrival_time ;
                     Random_Item = randi(1,20);
                     Array_2 = [Random_Item];
                     
                     fprintf('%2d\t%14s\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                     rnArray = [0];
                     interArrivalArray = [0];
                     
                     for i = 2 :  length(Array_AT);
                     
                         
                     %RN_AT = Array_AT(i);
                     %initialise I_AT
                     Inter_Arrival_Time = 0;
                     n=n+1;
                      
                     RN_AT = Array_AT(i);
                     
                     rnArray = [rnArray, RN_AT];
                     
                     % CUSTOMER >1
                         if RN_AT >= 1 && RN_AT <=18
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 1;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 1;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         %fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                            
                            
                         elseif RN_AT >= 19 && RN_AT <=42
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 2;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 2;  
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item]; 
                         
                         %fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item); 
                         
                         elseif RN_AT >= 43 && RN_AT <=68
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 3;
                         %disc(Inter_Arrival_Time)                            
                         Arrival_time = Arrival_time + 3;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         %fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         elseif RN_AT >= 69 && RN_AT <=90
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 4;
                         %disc(Inter_Arrival_Time)    
                         Arrival_time = Arrival_time + 4;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         %fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         else
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 5;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 5;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         %fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         end
                         
                         interArrivalArray = [interArrivalArray, Inter_Arrival_Time];
                end  
                
                disp(rnArray);
                disp(interArrivalArray);
                disp(Array_AT);
                disp(Array_2);
                
                for i = 2 : y - 1
                    fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', i, rnArray(i), interArrivalArray(i), Array_AT(i), Array_2(i));
                end
                
              %initialise default array with +1 for 1st customer
                         fprintf('\n');
                         
                         %Array_2 contain the number of item inside the array
                         %disp(length(Array_2));  
                         
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
                         
           %Array for RN of service number
            RN_Service_Time=[];
            %Array_RN_Service_Number = lcgAT(length(Array_2));
                                
                                
                                fprintf('\n');
                              % disp(RN_Service_Time);
                              %RN_Service_Time(1)= lcg(1);

                                
                                for  i = 2 : length(Array_2)
                                    RN_Service_Time(i) = lcgAT(1);
                                    Z = lcgAT(1);
                                    RN_Service_Time = [RN_Service_Time, Z];
                                end
                                
                                %initialise Column data 
                                Service_Time=[];
            
                                C1_Cus = [];
                                C2_Cus = [];
                                C3_Cus = [];
                                
                                 %disp(Array_2);               
                                 %adjust the number of customer flow in counter 3
                                 for i = 1 : length(Array_2)
                                                    
                                   if length(C3_Cus) <= ceil(length(Array_2)*0.3)
                                           
                                       if Array_2(i) <=5
                                           C3_Cus = [C3_Cus,i];
                                                   
                                           if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 18
                                               Service_Time(i) = 1;
                                                        
                                           elseif RN_Service_Time(i) >= 19  && RN_Service_Time(i) <= 42
                                               Service_Time(i) = 2;
                                                         
                                           elseif RN_Service_Time(i) >= 43  && RN_Service_Time(i) <= 68
                                               Service_Time(i) = 3;
                                                         
                                           elseif RN_Service_Time(i) >= 69  && RN_Service_Time(i) <= 90
                                               Service_Time(i) = 4;
                                                         
                                           else
                                               Service_Time(i) = 5;
                                           end
                                                   
                                   elseif length(C1_Cus) == 0 && length(C2_Cus)==0
                                           C1_Cus = [C1_Cus,i];
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 5;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 6;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 8;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 9;
                                                         
                                             else
                                                Service_Time(i) = 10;
                                             end
                                                   
                                                   
                                                   
                                   elseif length(C1_Cus) <= length(C2_Cus)
                                                                                                     
                                           C1_Cus = [C1_Cus,i];
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 5;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 6;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 8;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 9;
                                                         
                                             else
                                                Service_Time(i) = 10;
                                             end
                                                     
                                                                              
                                    
                                   else 
                                       C2_Cus = [C2_Cus,i];                                                 
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 6;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 8;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 9;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 10;
                                                         
                                             else
                                                Service_Time(i) = 11;
                                             end
                                                 
                                        end
                                   end
                             end
                                  


                         %disp(Service_Time);
                         %disp(C1_Cus);
                         %disp(C2_Cus);
                         %disp(C3_Cus);
                         
                         %disp(C3_Cus(1));
                         %disp(C3_Cus(2));
                         %disp(C3_Cus(3));
                             
                             Time_Service_Begin=0;
                             Time_Service_End=0;
                             Waiting_time=0;
                             Time_Spend_in_the_system=0;
                             
                             %initialise first row for the counter 3
                             
                             for i = 1 : length(C3_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C3_Cus(i))=0;
                                     Time_Service_Begin(C3_Cus(i))= Array_AT(C3_Cus(i));
                                     Time_Service_End(C3_Cus(i)) = Time_Service_Begin(C3_Cus(i)) + Service_Time(C3_Cus(i));
                                     Time_Spend_in_the_system(C3_Cus(i)) = Time_Service_End(C3_Cus(i)) -Array_AT(C3_Cus(i));
                                    
                                 else
                                     Waiting_time(C3_Cus(i))=Time_Service_End(C3_Cus(i-1)) - Array_AT(C3_Cus(i));
                                     if Waiting_time(C3_Cus(i))<=0
                                         Waiting_time(C3_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C3_Cus(i))= Waiting_time(C3_Cus(i)) + Array_AT(C3_Cus(i));
                                     Time_Service_End(C3_Cus(i)) = Time_Service_Begin(C3_Cus(i)) + Service_Time(C3_Cus(i));
                                     Time_Spend_in_the_system(C3_Cus(i)) = Time_Service_End(C3_Cus(i)) - Array_AT(C3_Cus(i));
                                 end
                                 
                             end
                                     
                             
                             
                           for i = 1 : length(C1_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C1_Cus(i))=0;
                                     Time_Service_Begin(C1_Cus(i))= Array_AT(C1_Cus(i));
                                     Time_Service_End(C1_Cus(i)) = Time_Service_Begin(C1_Cus(i)) + Service_Time(C1_Cus(i));
                                     Time_Spend_in_the_system(C1_Cus(i)) = Time_Service_End(C1_Cus(i)) -Array_AT(C1_Cus(i));
                                    
                                 else
                                     Waiting_time(C1_Cus(i))=Time_Service_End(C1_Cus(i-1)) - Array_AT(C1_Cus(i));
                                     if Waiting_time(C1_Cus(i))<=0
                                         Waiting_time(C1_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C1_Cus(i))= Waiting_time(C1_Cus(i)) + Array_AT(C1_Cus(i));
                                     Time_Service_End(C1_Cus(i)) = Time_Service_Begin(C1_Cus(i)) + Service_Time(C1_Cus(i));
                                     Time_Spend_in_the_system(C1_Cus(i)) = Time_Service_End(C1_Cus(i)) - Array_AT(C1_Cus(i));
                                 end
                           end
                           
                           
                           
                           
                          for i = 1 : length(C2_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C2_Cus(i))=0;
                                     Time_Service_Begin(C2_Cus(i))= Array_AT(C2_Cus(i));
                                     Time_Service_End(C2_Cus(i)) = Time_Service_Begin(C2_Cus(i)) + Service_Time(C2_Cus(i));
                                     Time_Spend_in_the_system(C2_Cus(i)) = Time_Service_End(C2_Cus(i)) -Array_AT(C2_Cus(i));
                                    
                                 else
                                     Waiting_time(C2_Cus(i))=Time_Service_End(C2_Cus(i-1)) - Array_AT(C2_Cus(i));
                                     if Waiting_time(C2_Cus(i))<=0
                                         Waiting_time(C2_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C2_Cus(i))= Waiting_time(C2_Cus(i)) + Array_AT(C2_Cus(i));
                                     Time_Service_End(C2_Cus(i)) = Time_Service_Begin(C2_Cus(i)) + Service_Time(C2_Cus(i));
                                     Time_Spend_in_the_system(C2_Cus(i)) = Time_Service_End(C2_Cus(i)) - Array_AT(C2_Cus(i));
                                 end
                           end
                                   
                             
                             

                           fprintf('\n'); 
                         %Display counter 1
                         disp('Counter 1');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');
                           
                         for i = 1 : length(C1_Cus)
                
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C1_Cus(i) , RN_Service_Time(C1_Cus(i)) , Service_Time(C1_Cus(i))  , Time_Service_Begin(C1_Cus(i))  ,  Time_Service_End(C1_Cus(i))  ,  Waiting_time(C1_Cus(i)) ,  Time_Spend_in_the_system(C1_Cus(i)));
                             
                         end
                             
                         
                         fprintf('\n');
                         
                         %Display counter 2
                         disp('Counter 2');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');
                         for i = 1 : length(C2_Cus)
                             
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C2_Cus(i) , RN_Service_Time(C2_Cus(i)) , Service_Time(C2_Cus(i))  , Time_Service_Begin(C2_Cus(i))  ,  Time_Service_End(C2_Cus(i))  ,  Waiting_time(C2_Cus(i)) ,  Time_Spend_in_the_system(C2_Cus(i)));
                             
                         end  
  
                         fprintf('\n');
                         
                         %Display counter 3
                         disp('Counter 3');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');                                                             
                         for i = 1 : length(C3_Cus)
                             
                             
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C3_Cus(i) , RN_Service_Time(C3_Cus(i)) , Service_Time(C3_Cus(i))  , Time_Service_Begin(C3_Cus(i))  , Time_Service_End(C3_Cus(i))  ,  Waiting_time(C3_Cus(i)) ,  Time_Spend_in_the_system(C3_Cus(i)));
                             
                         end
                                                            
                        %calculate average waiting time
                        totalWaitingTime = 0;
                        for i = 2: length(C1_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C1_Cus(i));
                        end
                        for i = 2: length(C2_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C2_Cus(i));
                        end
                        for i = 2: length(C3_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C3_Cus(i));
                        end
                        AverageWaitingTime = totalWaitingTime / y;
                        disp('Average waiting time of a customer = ', AverageWaitingTime);
                        
                        %calculate average interarrival time
                        total_inter_arrival = 0;
                        for i = 2: length(Array_AT)
                            RN_AT = Array_AT(i);
                            if RN_AT >= 1 && RN_AT <=18
                               total_inter_arrival = total_inter_arrival + 1;
                        
                            elseif RN_AT >= 19 && RN_AT <=42
                                total_inter_arrival = total_inter_arrival + 2;
                         
                            elseif RN_AT >= 43 && RN_AT <=68
                                total_inter_arrival = total_inter_arrival + 3;
                             
                            elseif RN_AT >= 69 && RN_AT <=90
                             total_inter_arrival = total_inter_arrival + 4;
                         
                            else
                             total_inter_arrival = total_inter_arrival + 5;
                            end
                        end
                        AverageInter_arrival = total_inter_arrival /y;
                        disp('Average inter-arrival time = ',AverageInter_arrival);
                        
                        %calculate average time spent
                        totalTimeSpent = 0;
                        for i = 2: length(C1_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C1_Cus(i));
                        end
                        for i = 2: length(C2_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C2_Cus(i));
                        end
                        for i = 2: length(C3_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C3_Cus(i));
                        end
                        AverageTimeSpent = totalTimeSpent / y;
                        disp('Average waiting time of a customer = ', AverageTimeSpent);
                        
                        %calculate probability customer has to wait
                        n = 0;
                        for i = 2: length(C1_Cus)
                            if (Waiting_time(C1_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        for i = 2: length(C2_Cus)
                            if (Waiting_time(C2_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        for i = 2: length(C3_Cus)
                            if (Waiting_time(C3_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        Probability = n / y;
                        disp('Probability that a customer has to wait in the queue = ', Probability);
                        
                        %calculate average service time for each counter
                        ServiceTimeC1 = 0;
                        for i = 2: length(C1_Cus)
                            ServiceTimeC1 = ServiceTimeC1 + Service_Time(C1_Cus(i));
                        end
                        AverageServiceC1 = ServiceTimeC1 / length(C1_Cus);
                        disp('Average service time for counter 1 = ' , AverageServiceC1);
                        ServiceTimeC2 = 0;
                        for i = 2: length(C2_Cus)
                            ServiceTimeC2 = ServiceTimeC2 + Service_Time(C2_Cus(i));
                        end
                        AverageServiceC2 = ServiceTimeC2 / length(C2_Cus);
                        disp('Average service time for counter 2 = ' , AverageServiceC2);
                        ServiceTimeC3 = 0;
                        for i = 2: length(C3_Cus)
                            ServiceTimeC3 = ServiceTimeC3 + Service_Time(C3_Cus(i));
                        end
                        AverageServiceC3 = ServiceTimeC3 / length(C3_Cus);
                        disp('Average service time for counter 3 = ' , AverageServiceC3);
                        
              
        case 'uniform'
            %Generate Table for 3 counter
            Range_C1 =[15,20,25,15,15,10];
            Service_Time_C1 = [5,6,7,8,9,10]; 
            
            Range_C2 =[15,20,25,15,15,10];
            Service_Time_C2 = [6,7,8,9,10,11];
            
            Range_C3 =[10,10,20,20,40];
            Service_Time_C3 = [1,2,3,4,5];
           
           
           
           
            
            %[rows, cols] = size(Range);
            
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
            disp('Counter 1')
            disp('Service_time   Probability   CDF    Range') 
                            for  i = 1 : length(Range_C1)
                                
                                
                                p = Range_C1(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C1(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C1(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;
                            
            fprintf('\n')                
            disp('Counter 2')
            disp('Service_time   Probability   CDF    Range')
                            for  i = 1 : length(Range_C2)
                                
                                
                               p = Range_C1(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C2(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C1(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
            fprintf('\n')            
            disp('Counter 3')
            disp('Service_time   Probability   CDF    Range')
                            for  i = 1 : length(Range_C3)
                                
                                
                                p = Range_C3(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_C3(i);
                                
                                fprintf('%7.0d\t%15.2f\t%9.2f\t%4d-%d\n', Service_Time_C3(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;
                                
                            end
                            
            %initailise
            n=1;
            cdf=0;
            range = 0;             
                            
            fprintf('\n')            
            %disp('Inter-arrival Time')
            disp('Inter-arrival Time   Probability   CDF    Range')
                        Range_IT = [18,24,26,22,10];
              Inter_arrival_Time= [1,2,3,4,5];
                for(i=1 : length(Inter_arrival_Time))
                    
                                p = Range_IT(i)*0.01;
                                cdf = cdf + p;
                                range = range + Range_IT(i);
                                
                                fprintf('%10.0d\t%18.2f\t%9.2f\t%4d-%d\n', Inter_arrival_Time(i),p , cdf , n , range);
                                n= 1 + range;
                                i=i+1;  
                end 
                
               
             fprintf('\n')  
             %initailise
             n=0;
             cdf=0;
             range = 0;  
             
             %input default is integer
             y = input ( 'Please input the number Of customer :');
                                 
             
             disp(' n   RN for Inter-arrival time   Inter-arrival time    Arrival time    Number of item aquired')
             
             
             %Array_lcg = [];
             Array_AT = lcgAT(y);
             i =1;
             %disp(Array_AT);
             %disp(Array_AT(1));
        
             %First customer
                     n = 1;
                     RN_AT = '-';
                     
                     %disp(RN_AT);
                     Inter_Arrival_Time = 0;
                     Arrival_time = 0;
                     Array_AT(1) = Arrival_time ;
                     Random_Item = randi(1,20);
                     Array_2 = [Random_Item];
                     
                     fprintf('%2d\t%14s\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
             
                     for i = 2 :  length(Array_AT);
                     
                         
                     %RN_AT = Array_AT(i);
                     %initialise I_AT
                     Inter_Arrival_Time = 0;
                     n=n+1;
                      
                     RN_AT = Array_AT(i);
                     
                     
                     % CUSTOMER >1
                         if RN_AT >= 1 && RN_AT <=18
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 1;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 1;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                            
                            
                         elseif RN_AT >= 19 && RN_AT <=42
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 2;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 2;  
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item]; 
                         
                         fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item); 
                         
                         elseif RN_AT >= 43 && RN_AT <=68
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 3;
                         %disc(Inter_Arrival_Time)                            
                         Arrival_time = Arrival_time + 3;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         elseif RN_AT >= 69 && RN_AT <=90
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 4;
                         %disc(Inter_Arrival_Time)    
                         Arrival_time = Arrival_time + 4;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         else
                         %disc(RN_AT);
                         Inter_Arrival_Time = Inter_Arrival_Time + 5;
                         %disc(Inter_Arrival_Time)
                         Arrival_time = Arrival_time + 5;
                         Array_AT(i) = Arrival_time;
                         Random_Item = randi(1,20);
                         Array_2 = [Array_2 , Random_Item];
                         
                         fprintf('%2d\t%14d\t%24d\t%19d\t%20d\n', n , RN_AT, Inter_Arrival_Time , Arrival_time, Random_Item);
                         
                         end
                         
                end  
              
              
              %initialise default array with +1 for 1st customer
                         fprintf('\n');
                         
                         %Array_2 contain the number of item inside the array
                         %disp(length(Array_2));  
                         
            %initailise
            n=1;
            cdf=0;
            range = 0;
            
                         
           %Array for RN of service number
            RN_Service_Time=[];
                                
                                
                              fprintf('\n');
                              % disp(RN_Service_Time);

                                
                                for  i = 2 : length(Array_2)
                                    RN_Service_Time(i) = rvgUni(1,100,1);
                                    Z = rvgUni(1,100,1);
                                    RN_Service_Time = [RN_Service_Time, Z];
                                end
                                
                                %initialise Column data 
                                Service_Time=[];
            
                                C1_Cus = [];
                                C2_Cus = [];
                                C3_Cus = [];
                                
                                 %disp(Array_2);               
                                 %adjust the number of customer flow in counter 3
                                 for i = 1 : length(Array_2)
                                                    
                                   if length(C3_Cus) <= ceil(length(Array_2)*0.3)
                                           
                                       if Array_2(i) <=5
                                           C3_Cus = [C3_Cus,i];
                                                   
                                           if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 18
                                               Service_Time(i) = 1;
                                                        
                                           elseif RN_Service_Time(i) >= 19  && RN_Service_Time(i) <= 42
                                               Service_Time(i) = 2;
                                                         
                                           elseif RN_Service_Time(i) >= 43  && RN_Service_Time(i) <= 68
                                               Service_Time(i) = 3;
                                                         
                                           elseif RN_Service_Time(i) >= 69  && RN_Service_Time(i) <= 90
                                               Service_Time(i) = 4;
                                                         
                                           else
                                               Service_Time(i) = 5;
                                           end
                                                   
                                   elseif length(C1_Cus) == 0 && length(C2_Cus)==0
                                           C1_Cus = [C1_Cus,i];
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 5;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 6;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 8;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 9;
                                                         
                                             else
                                                Service_Time(i) = 10;
                                             end
                                                   
                                                   
                                                   
                                   elseif length(C1_Cus) <= length(C2_Cus)
                                                                                                     
                                           C1_Cus = [C1_Cus,i];
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 5;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 6;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 8;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 9;
                                                         
                                             else
                                                Service_Time(i) = 10;
                                             end
                                                     
                                                                              
                                    
                                   else 
                                       C2_Cus = [C2_Cus,i];                                                 
                                                   
                                             if RN_Service_Time(i) >= 1  && RN_Service_Time(i) <= 15                                                 
                                                Service_Time(i) = 6;
                                                        
                                             elseif RN_Service_Time(i) >= 16  && RN_Service_Time(i) <= 35
                                                Service_Time(i) = 7;
                                                         
                                             elseif RN_Service_Time(i) >= 36  && RN_Service_Time(i) <= 60
                                                Service_Time(i) = 8;
                                                         
                                             elseif RN_Service_Time[i] >= 61  && RN_Service_Time(i) <= 75
                                                Service_Time(i) = 9;
                                                
                                             elseif RN_Service_Time[i] >= 76  && RN_Service_Time(i) <= 90
                                                Service_Time(i) = 10;
                                                         
                                             else
                                                Service_Time(i) = 11;
                                             end
                                                 
                                        end
                                   end
                             end
                                  


                         %disp(Service_Time);
                         disp(C1_Cus);
                         disp(C2_Cus);
                         disp(C3_Cus);
                             
                             Time_Service_Begin=0;
                             Time_Service_End=0;
                             Waiting_time=0;
                             Time_Spend_in_the_system=0;
                             
                             %initialise first row for the counter 3
                             
                             for i = 1 : length(C3_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C3_Cus(i))=0;
                                     Time_Service_Begin(C3_Cus(i))= Array_AT(C3_Cus(i));
                                     Time_Service_End(C3_Cus(i)) = Time_Service_Begin(C3_Cus(i)) + Service_Time(C3_Cus(i));
                                     Time_Spend_in_the_system(C3_Cus(i)) = Time_Service_End(C3_Cus(i)) -Array_AT(C3_Cus(i));
                                    
                                 else
                                     Waiting_time(C3_Cus(i))=Time_Service_End(C3_Cus(i-1)) - Array_AT(C3_Cus(i));
                                     if Waiting_time(C3_Cus(i))<=0
                                         Waiting_time(C3_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C3_Cus(i))= Waiting_time(C3_Cus(i)) + Array_AT(C3_Cus(i));
                                     Time_Service_End(C3_Cus(i)) = Time_Service_Begin(C3_Cus(i)) + Service_Time(C3_Cus(i));
                                     Time_Spend_in_the_system(C3_Cus(i)) = Time_Service_End(C3_Cus(i)) - Array_AT(C3_Cus(i));
                                 end
                             end
                                     
                             
                             
                           for i = 1 : length(C1_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C1_Cus(i))=0;
                                     Time_Service_Begin(C1_Cus(i))= Array_AT(C1_Cus(i));
                                     Time_Service_End(C1_Cus(i)) = Time_Service_Begin(C1_Cus(i)) + Service_Time(C1_Cus(i));
                                     Time_Spend_in_the_system(C1_Cus(i)) = Time_Service_End(C1_Cus(i)) -Array_AT(C1_Cus(i));
                                    
                                 else
                                     Waiting_time(C1_Cus(i))=Time_Service_End(C1_Cus(i-1)) - Array_AT(C1_Cus(i));
                                     if Waiting_time(C1_Cus(i))<=0
                                         Waiting_time(C1_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C1_Cus(i))= Waiting_time(C1_Cus(i)) + Array_AT(C1_Cus(i));
                                     Time_Service_End(C1_Cus(i)) = Time_Service_Begin(C1_Cus(i)) + Service_Time(C1_Cus(i));
                                     Time_Spend_in_the_system(C1_Cus(i)) = Time_Service_End(C1_Cus(i)) - Array_AT(C1_Cus(i));
                                 end
                           end
                           
                          for i = 1 : length(C2_Cus)
                                 
                                 if i == 1
                                     Waiting_time(C2_Cus(i))=0;
                                     Time_Service_Begin(C2_Cus(i))= Array_AT(C2_Cus(i));
                                     Time_Service_End(C2_Cus(i)) = Time_Service_Begin(C2_Cus(i)) + Service_Time(C2_Cus(i));
                                     Time_Spend_in_the_system(C2_Cus(i)) = Time_Service_End(C2_Cus(i)) -Array_AT(C2_Cus(i));
                                    
                                 else
                                     Waiting_time(C2_Cus(i))=Time_Service_End(C2_Cus(i-1)) - Array_AT(C2_Cus(i));
                                     if Waiting_time(C2_Cus(i))<=0
                                         Waiting_time(C2_Cus(i))=0;
                                     end
                                         
                                     Time_Service_Begin(C2_Cus(i))= Waiting_time(C2_Cus(i)) + Array_AT(C2_Cus(i));
                                     Time_Service_End(C2_Cus(i)) = Time_Service_Begin(C2_Cus(i)) + Service_Time(C2_Cus(i));
                                     Time_Spend_in_the_system(C2_Cus(i)) = Time_Service_End(C2_Cus(i)) - Array_AT(C2_Cus(i));
                                 end
                           end
                                   
                             
                             

                         fprintf('\n'); 
                         %Display counter 1
                         disp('Counter 1');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');
                           
                         for i = 1 : length(C1_Cus)
                
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C1_Cus(i) , RN_Service_Time(C1_Cus(i)) , Service_Time(C1_Cus(i))  , Time_Service_Begin(C1_Cus(i))  ,  Time_Service_End(C1_Cus(i))  ,  Waiting_time(C1_Cus(i)) ,  Time_Spend_in_the_system(C1_Cus(i)));
                             
                         end
                             
                         
                         fprintf('\n');
                         
                         %Display counter 2
                         disp('Counter 2');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');
                         for i = 1 : length(C2_Cus)
                             
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C2_Cus(i) , RN_Service_Time(C2_Cus(i)) , Service_Time(C2_Cus(i))  , Time_Service_Begin(C2_Cus(i))  ,  Time_Service_End(C2_Cus(i))  ,  Waiting_time(C2_Cus(i)) ,  Time_Spend_in_the_system(C2_Cus(i)));
                             
                         end  
  
                         fprintf('\n');
                         
                         %Display counter 3
                         disp('Counter 3');
                         disp(' n   RN for service time    Service time    Time service begin     Time service end      Waiting time    Time spends in the system');                                                             
                         for i = 1 : length(C3_Cus)
                             
                             
                             fprintf('%2d\t%12d\t%19d\t%17d\t%23d\t%17d\t%22d\n',  C3_Cus(i) , RN_Service_Time(C3_Cus(i)) , Service_Time(C3_Cus(i))  , Time_Service_Begin(C3_Cus(i))  , Time_Service_End(C3_Cus(i))  ,  Waiting_time(C3_Cus(i)) ,  Time_Spend_in_the_system(C3_Cus(i)));
                             
                         end
                                                            
                        %calculate average waiting time
                        totalWaitingTime = 0;
                        for i = 2: length(C1_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C1_Cus(i));
                        end
                        for i = 2: length(C2_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C2_Cus(i));
                        end
                        for i = 2: length(C3_Cus)
                            totalWaitingTime = totalWaitingTime + Waiting_time(C3_Cus(i));
                        end
                        AverageWaitingTime = totalWaitingTime / y;
                        disp('Average waiting time of a customer = ', AverageWaitingTime);
                        
                        %calculate average interarrival time
                        total_inter_arrival = 0;
                        for i = 2: length(Array_AT)
                            RN_AT = Array_AT(i);
                            if RN_AT >= 1 && RN_AT <=18
                               total_inter_arrival = total_inter_arrival + 1;
                        
                            elseif RN_AT >= 19 && RN_AT <=42
                                total_inter_arrival = total_inter_arrival + 2;
                         
                            elseif RN_AT >= 43 && RN_AT <=68
                                total_inter_arrival = total_inter_arrival + 3;
                             
                            elseif RN_AT >= 69 && RN_AT <=90
                             total_inter_arrival = total_inter_arrival + 4;
                         
                            else
                             total_inter_arrival = total_inter_arrival + 5;
                            end
                        end
                        AverageInter_arrival = total_inter_arrival /y;
                        disp('Average inter-arrival time = ',AverageInter_arrival);
                        
                        %calculate average time spent
                        totalTimeSpent = 0;
                        for i = 2: length(C1_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C1_Cus(i));
                        end
                        for i = 2: length(C2_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C2_Cus(i));
                        end
                        for i = 2: length(C3_Cus)
                            totalTimeSpent = totalTimeSpent + Time_Spend_in_the_system(C3_Cus(i));
                        end
                        AverageTimeSpent = totalTimeSpent / y;
                        disp('Average waiting time of a customer = ', AverageTimeSpent);
                        
                        %calculate probability customer has to wait
                        n = 0;
                        for i = 2: length(C1_Cus)
                            if (Waiting_time(C1_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        for i = 2: length(C2_Cus)
                            if (Waiting_time(C2_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        for i = 2: length(C3_Cus)
                            if (Waiting_time(C3_Cus(i)) > 0)
                                n = n+1;
                            end
                        end
                        Probability = n / y;
                        disp('Probability that a customer has to wait in the queue = ', Probability);
                        
                        %calculate average service time for each counter
                        ServiceTimeC1 = 0;
                        for i = 2: length(C1_Cus)
                            ServiceTimeC1 = ServiceTimeC1 + Service_Time(C1_Cus(i));
                        end
                        AverageServiceC1 = ServiceTimeC1 / length(C1_Cus);
                        disp('Average service time for counter 1 = ' , AverageServiceC1);
                        ServiceTimeC2 = 0;
                        for i = 2: length(C2_Cus)
                            ServiceTimeC2 = ServiceTimeC2 + Service_Time(C2_Cus(i));
                        end
                        AverageServiceC2 = ServiceTimeC2 / length(C2_Cus);
                        disp('Average service time for counter 2 = ' , AverageServiceC2);
                        ServiceTimeC3 = 0;
                        for i = 2: length(C3_Cus)
                            ServiceTimeC3 = ServiceTimeC3 + Service_Time(C3_Cus(i));
                        end
                        AverageServiceC3 = ServiceTimeC3 / length(C3_Cus);
                        disp('Average service time for counter 3 = ' , AverageServiceC3);
                        
                            
        case 'no'
            
            disp('See you next time!')
            
            
        otherwise
        disp('Invalid input. Please input Yes or No.')
    end
    
    
    

    
    
    
    
    
    
    
    
    
    
    
    
    
    
                                
                                