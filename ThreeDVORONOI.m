clc
clear all
close all
%==========================================================================
%==========================================================================
%Written By: Deepak Panda
%==========================================================================
%==========================================================================
%Input Parameters
%==========================================================================
disp(strcat('Program started: ', datestr(now)));
mceps=10^-6;
LN= 10^4;
%Relative density
Relden=0.1;
%Height of the structure
h=8;
%Width of the structure
w=8;
%Thickness of the structure
th=8;
%bmelms represents number of elements each strut is divided into.
bmelms=1;
%This parameter is used for removal of struts from random locations. 
number_to_remove_struts=0;
%Voronoi data points imported from voro++ source code.
%==========================================================================
%==========================================================================
A1=importdata('Cubic_Lattice_24.dat');
%  fid=fopen('Cubic_Lattice_8.dat');
%  tline = fgetl(fid);
%  A1=[];c=0;fval=[1 10 100 1000 10000];
%  kl=0;
%  while (ischar(tline))
%      kl=kl+1;
%      l=length(tline);
%      c=c+1;
%      if(l==0)
%      A1(c,:)=[inf inf inf];
%      else
%      dval=double(tline);
%      sp=find(dval==32);
%      sp(2:3)=sp;
%      sp(1)=1;
%      sp(4)=length(tline);
%      N{1}=dval(sp(1):sp(2)-1);
%      N{2}=dval(sp(2)+1:sp(3)-1);
%      N{3}=dval(sp(3)+1:sp(4));
%      for i=1:3
%          num=[];
%          num=N{i};
%          s=0;
%          if(~isempty(find(num==46)) && isempty(find(num==101)))
%              p=find(num==46);cc=0;
%              for kk=p-1:-1:1
%                  cc=cc+1;
%                  s=s+fval(cc)*(num(kk)-48);
%              end
%              cc=0;
%              for kk=p+1:length(num)
%                  cc=cc+1;
%                  s=s+(num(kk)-48)/(10^cc);
%              end
%          elseif(~isempty(find(num==101)))
%             % tline
%              s=0;
%          else
%              cc=0;
%              for kk=length(num):-1:1
%                  cc=cc+1;
%                  s=s+fval(cc)*(num(kk)-48);
%              end
%          end
%          A1(c,i)=s;
%      end
%      end
%      tline = fgetl(fid);
%      
%  end
%  figure(1);
%  plot3(A1(:,1),A1(:,2), A1(:,3) ,'b-', 'LineWidth',1);
% axis off;
%hold on;
% saveas(gcf, 'logN_3_With_inplane_b_struts.png');
%==========================================================================
%==========================================================================
% Voronoi Strut/Edge info from vornoi vertices
%==========================================================================
%==========================================================================

vx=zeros(2,(length(A1)-1));
vy=zeros(2,(length(A1)-1));
vz=zeros(2,(length(A1)-1));
ccc=1;
for i=1:(length(A1)-1)
    vx(:,i)=[A1(i,1);A1(i+1,1)];
    vy(:,i)=[A1(i,2);A1(i+1,2)];
    vz(:,i)=[A1(i,3);A1(i+1,3)];
    ccc=ccc+1;
end

  %figure(3); 
  %plot3(vx,vy,vz,'k-', 'LineWidth',2);
  %hold on;
  %axis off;
%==========================================================================
%==========================================================================
%Removal of edges of the cube
%==========================================================================
%==========================================================================

% t=1;
% for i=1:length(vx(1,:))
%      checkc1= vy(1,t)<mceps && vy(2,t)<mceps && vz(1,t)< mceps && vz(2,t) < mceps;
%      checkc2= abs(vx(1,t)-w)<mceps && abs(vx(2,t)-w)<mceps && vz(1,t)< mceps&& vz(2,t) < mceps;
%      checkc3= abs(vy(1,t)-th)<mceps &&  abs(vy(2,t)-th)<mceps && vz(1,t)< mceps && vz(2,t) < mceps;
%      checkc4= vx(1,t)<mceps && vx(2,t)<mceps && vz(1,t)<mceps && vz(2,t)<mceps;
%      checkc5= vx(1,t)<mceps && vx(2,t)<mceps && vy(1,t)<mceps && vy(2,t)<mceps;
%      checkc6= abs(vx(1,t)-w)<mceps && abs(vx(2,t)-w)<mceps && vy(1,t)<mceps && vy(2,t)<mceps;
%      checkc7= abs(vx(1,t)-w)<mceps && abs(vx(2,t)-w)<mceps && abs(vy(1,t)-th)<mceps && abs(vy(2,t)-th)<mceps;
%      checkc8= vx(1,t)<mceps && vx(2,t)<mceps && abs(vy(1,t)-th)<mceps && abs(vy(2,t)-th)<mceps;
%      checkc9= vy(1,t)<mceps && vy(2,t)<mceps && abs(vz(1,t)-h)<mceps && abs(vz(2,t)-h)<mceps;
%      checkc10= abs(vx(1,t)-w)<mceps && abs(vx(2,t)-w)<mceps && abs(vz(1,t)-h)<mceps && abs(vz(2,t)-h)<mceps;
%      checkc11= abs(vy(1,t)-th)<mceps &&  abs(vy(2,t)-th)<mceps && abs(vz(1,t)-h)<mceps && abs(vz(2,t)-h)<mceps;
%      checkc12= vx(1,t)<mceps && vx(2,t)<mceps && abs(vz(1,t)-h)<mceps && abs(vz(2,t)-h)<mceps;
%      
%    if checkc1 ||checkc2 ||checkc3 || checkc4 || checkc5 || checkc6|| ...
%            checkc7 || checkc8 || checkc9 || checkc10 || checkc11|| ...
%            checkc12
%         vx(:,t)=[];
%         vy(:,t)=[];
%         vz(:,t)=[];
%     else
%         t=t+1;
%   end
% end
% % figure(5)
% % plot3(vx,vy,vz, 'b-', 'LineWidth', 3);     
% %hold on;
% %axis off;
% 
% %==========================================================================
% %==========================================================================
% % Random removal of struts from the boundary planes
% %==========================================================================
% %==========================================================================
% 
%  t=1;
% for i=1:length(vx(1,:))
%     checkc1= ((vx(1,t)<mceps && vx(2,t)<mceps) || (vx(1,t)==w && vx(2,t)==w))|| ...
%               ((vy(1,t)<mceps && vy(2,t)<mceps )|| (vy(1,t)==th && vy(2,t)==th))|| ...
%               ((vz(1,t)<mceps && vz(2,t)<mceps) || ((vz(1,t)==h && vz(2,t)==h)));
% 
%     if  checkc1 
%          vx(:,t)=[];
%          vy(:,t)=[];
%          vz(:,t)=[];
%     else
%         t=t+1;
%     end
% end
% figure(6); 
% plot3(vx,vy,vz, 'b-', 'LineWidth',3);
% axis off;
% hold on
%saveas(gcf, 'logN_3_Voro.png');
disp(strcat('Boundary struts removed: ', datestr(now)));

%==========================================================================
%==========================================================================
%Deleting the duplicate struts
%==========================================================================
%==========================================================================

j=1;
for t=length(vx(1,:)):-1:1
  for i =length(vx(1,:)):-1:(t+1)
     if  abs(vx(1,t)-vx(1,i))<mceps && abs(vx(2,t) - vx(2,i))<mceps  ...
          &&  abs(vy(1,t) - vy(1,i))<mceps && abs(vy(2,t) - vy(2,i))<mceps...
          && abs(vz(1,t) - vz(1,i))<mceps && abs(vz(2,t) - vz(2,i))<mceps ||...
          abs(vx(1,t) - vx(2,i))<mceps && abs(vx(2,t) - vx(1,i))<mceps  ...
          &&  abs(vy(1,t) - vy(2,i))<mceps && abs(vy(2,t) - vy(1,i))<mceps...
          && abs(vz(1,t) - vz(2,i))<mceps && abs(vz(2,t) - vz(1,i))<mceps
      vx(:,i)=[];
      vy(:,i)=[];
      vz(:,i)=[];
      
      j=j+1;  
     end 
  end
 
end
disp(strcat('Duplicate Struts removed: ', datestr(now)));
%==========================================================================
%==========================================================================
%Check either any duplicate entries remaining
%==========================================================================
%==========================================================================
 
count_dup_Struts=0;
 for t=1:length(vx(1,:))
    for i=(t+1):length(vx(1,:))
        
       if   abs(vx(1,t)-vx(1,i))<mceps && abs(vx(2,t) - vx(2,i))<mceps  ...
          &&  abs(vy(1,t) - vy(1,i))<mceps && abs(vy(2,t) - vy(2,i))<mceps...
          && abs(vz(1,t) - vz(1,i))<mceps && abs(vz(2,t) - vz(2,i))<mceps ||...
          abs(vx(1,t) - vx(2,i))<mceps && abs(vx(2,t) - vx(1,i))<mceps  ...
          &&  abs(vy(1,t) - vy(2,i))<mceps && abs(vy(2,t) - vy(1,i))<mceps...
          && abs(vz(1,t) - vz(2,i))<mceps && abs(vz(2,t) - vz(1,i))<mceps
        count_dup_Struts=count_dup_Struts+1;
     
       end
    end
 end
%    figure(7)
%   plot3(vx,vy,vz, 'k-', 'LineWidth',1);
%   axis off;
%   saveas(gcf, 'Cube_10_Voro.png');


         

 %figure(12); 
 %plot3(vx,vy,vz, 'b-', 'LineWidth',3);
%==========================================================================
%==========================================================================
%Deleting Inf points
%==========================================================================
%========================================================================== 
t=1;
for i= 1:length(vx(1,:))
    if (vx(1,t)== inf || vx(2,t)== inf  )
        vx(:,t)=[];
        vy(:,t)=[];
        vz(:,t)=[];
    
    else
        t=t+1;
    end
end
%==========================================================================
%Deleting isolated struts
%==========================================================================

%==========================================================================
%==========================================================================
% Determination  of the total length and area of struts
%==========================================================================
%==========================================================================

Totlen=0;
for i=1:length(vx)
    L=sqrt((vx(2,i)-vx(1,i))^2 + (vy(2,i)-vy(1,i))^2 + (vz(2,i)-vz(1,i))^2);
    Totlen=Totlen+L;
end
Area_Strut= (Relden*(w*h*th))/Totlen;
fprintf(1,'Total length  : %d\n',  Totlen);
fprintf(1,'Cross-sectional area : %d\n', Area_Strut);
% %==========================================================================
% %==========================================================================
% %Find the struts whoose length is less than the area
% %==========================================================================
% %==========================================================================
% small_struts=0;
% t=1;
% k=1;
% for i=1:length(vx(1,:))
%     L1=sqrt((vx(2,t)-vx(1,t))^2 + (vy(2,t)-vy(1,t))^2 + (vz(2,t)-vz(1,t))^2) ;  
%     checkc18= (vx(1,t)>(mceps) && vx(2,t)>(mceps)) && (vy(1,t)>(mceps) && vy(2,t)>(mceps) ) && ...
%           (vz(1,t)>(mceps) && vz(2,t)>(mceps));
%     checkc19=  vx(1,t)<(w) && vx(2,t)<(w) && vy(1,t)<(h) && vy(2,t)<(h) && vz(1,t)<(th) && vz(2,t)<(th) ;
%        
%     if (L1<=((Area_Strut))) && checkc18 && checkc19
%      small_struts  =  small_struts+1;
%      vx3(1,k)=vx(1,t);
%      vy3(1,k)=vy(1,t);
%      vz3(1,k)=vz(1,t);
%      vx3(2,k)=vx(2,t);
%      vy3(2,k)=vy(2,t);
%      vz3(2,k)=vz(2,t);
%      k=k+1;
%      vx(:,t)=[];
%      vy(:,t)=[];
%      vz(:,t)=[];
%     else
%         t=t+1;
%     end
% end
% 
% %==========================================================================
% %Modifying Connectivity after deleting small struts
% %==========================================================================
% for i=1:length(vx3(1,:))
%     for j=1:length(vx(1,:))
%        if vx3(2,i)==vx(1,j) && vy3(2,i)==vy(1,j) && vz3(2,i)==vz(1,j)
%            vx(1,j)=vx3(1,i);
%            vy(1,j)=vy3(1,i);
%            vz(1,j)=vz3(1,i);
%        elseif vx3(2,i)==vx(2,j)&& vy3(2,i)==vy(2,j) && vz3(2,i)==vz(2,j) 
%            vx(2,j)=vx3(1,i);
%            vy(2,j)=vy3(1,i);
%            vz(2,j)=vz3(1,i);
%        end
%     end
% end 
% %==========================================================================
% t=1;
% for i=1:length(vx(1,:))
%    if (abs(vx(2,t)-vx(1,t))<mceps) && (abs(vy(2,t)-vy(1,t))<mceps) ...
%          && (abs(vz(2,t)-vz(1,t))<mceps) 
%      vx(:,t)=[];
%      vy(:,t)=[];
%      vz(:,t)=[];
%    else
%        t=t+1;
%    end
% end
%==========================================================================
%==========================================================================
% c=0;
% k=1;
% for i=1:length(vx)
%     for j=1:length(vx)
%         if (((i~=j) && (abs(vx(1,i)-vx(1,j))<mceps && abs(vy(1,i)-vy(1,j))<mceps && abs(vz(1,i)-vz(1,j))<mceps)...
%            ||((i~=j) && (abs(vx(1,i)-vx(2,j))<mceps && abs(vy(1,i)-vy(2,j))<mceps && abs(vz(1,i)-vz(2,j))<mceps))))...
%             || (((i~=j) && (abs(vx(2,i)-vx(1,j))<mceps && abs(vy(2,i)-vy(1,j))<mceps && abs(vz(2,i)-vz(1,j))<mceps)...
%              ||(i~=j)&& (abs(vx(2,i)-vx(2,j))<mceps && abs(vy(2,i)-vy(2,j))<mceps && abs(vz(2,i)-vz(2,j))<mceps)));
%           
%        c=c+1;
%         end
%     end
%     if c==0
%         isolated(k,1)= i;
%         k=k+1;
%                
%     end
%     c=0;
% end
% t=1;
% for i= length(vx(1,:)):-1:1
%     for j= 1:length(isolated(:,1))
%         if i == isolated(j,1)
%         vx(:,i)=[];
%         vy(:,i)=[];
%         vz(:,i)=[];
%         end
%     end
% end

%==========================================================================
%==========================================================================

t=1;
seed=90;
rng(seed,'twister');
b=randperm(length(vx(1,:)),number_to_remove_struts);
% b=sort(b,'ascend');
c= zeros(1,length(vx));
k1=1;
while(k1<= number_to_remove_struts)
    a=b(k1);
    c(a)= a;
    k1=k1+1;
end
for i=1:length(vx(1,:))
  checkc15 =  vx(1,t)>0.1 && vx(2,t)>0.1 && vy(1,t) >0.1 && vy(2,t)>0.1 ...
      && vz(1,t) >0.1 && vz(2,t)>0.1 &&  vx(1,t)<(w-0.1) && vx(2,t)<(w-0.1) ...
      && vy(1,t) <(h-0.1)&& vy(2,t) <(h-0.1) && vz(1,t) < (th-0.1) && vz(2,t) <(th-0.1);
    if (i==c(i))&& checkc15
         vx(:,t)=[];
         vy(:,t)=[];
         vz(:,t)=[];
    else
        t=t+1;
    end
end
%==========================================================================
%==========================================================================
% Determination  of the total length and area of struts
%==========================================================================
%==========================================================================

Totlen=0;
for i=1:length(vx)
    L=sqrt((vx(2,i)-vx(1,i))^2 + (vy(2,i)-vy(1,i))^2 + (vz(2,i)-vz(1,i))^2);
    Totlen=Totlen+L;
end
Area_Strut= (Relden*(w*h*th))/Totlen;
fprintf(1,'Total length  : %d\n',  Totlen);
fprintf(1,'Cross-sectional area : %d\n', Area_Strut);
%==========================================================================
%Determination of Totlen with out boundary struts
%==========================================================================
Totlen_woutbnd = 0;
for i=1:length(vx)
    if vx(1,i) == 0 || vx(2,i) ==0 || vx(1,i) == w || vx(2,i) == w || ...
          vy(1,i) == 0 || vy(2,i) ==0 || vy(1,i) == h || vy(2,i) == h || ...  
          vz(1,i) == 0 || vz(2,i) ==0 || vz(1,i) == t || vz(2,i) == t 
      L = 0;
    else
     L=sqrt((vx(2,i)-vx(1,i))^2 + (vy(2,i)-vy(1,i))^2 + (vz(2,i)-vz(1,i))^2);
     Totlen_woutbnd=Totlen_woutbnd+L;
    end
end

%==========================================================================
%==========================================================================
%Discretization
%==========================================================================
%==========================================================================

disp(strcat('Discretization started: ', datestr(now)));

for i=1: length(vx(1,:))
    for j=0:bmelms
        vx1(j+1,i)= vx(1,i)+ (j/bmelms)*(vx(2,i)-vx(1,i));
        vy1(j+1,i)= vy(1,i)+ (j/bmelms)*(vy(2,i)-vy(1,i));
        vz1(j+1,i)= vz(1,i)+ (j/bmelms)*(vz(2,i)-vz(1,i));
    end
end
disp(strcat('Discretization completed: ', datestr(now)));

%==========================================================================
%==========================================================================

count=1;
for i=1 :(length(vx1(1,:)))
    for j=1:bmelms
      vx2(:,count)=[vx1(j,i);vx1(j+1,i)];
      vy2(:,count)=[vy1(j,i);vy1(j+1,i)];
      vz2(:,count)=[vz1(j,i);vz1(j+1,i)];
      count=count+1;
    end
end
%     figure(8);
%     plot3(vx2,vy2,vz2, 'k-', 'LineWidth',1);

%==========================================================================
%Defining orientation to the n1 direction
%==========================================================================
for i=1:length(vx2(1,:))
    vx2(3,i)=(vx2(2,i)-vx2(1,i));
    vy2(3,i)=(vy2(2,i)-vy2(1,i));
    vz2(3,i)=(vz2(2,i)-vz2(1,i));
    vx2(5,i)=1;
    vy2(5,i)=1;
     if vz2(3,i)~=0
         vz2(5,i)= -(vx2(3,i)/vz2(3,i))-(vy2(3,i)/vz2(3,i));
     elseif vy2(3,i)~=0
         vy2(5,i)=-vx2(3,i)/vy2(3,i);
         vz2(5,i)=0;
     elseif vy2(3,i)==0 && vz2(3,i)==0
         vx2(5,i)=0;
         vz2(5,i)=1;
         vy2(5,i)=1;
     end
%   vx2(5,i)=vy2(3,i)*vz2(4,i) - vy2(4,i)*vz2(3,i);
%   vy2(5,i)=vx2(4,i)*vz2(3,i) - vx2(3,i)*vz2(4,i);
%   vz2(5,i)=vx2(3,i)*vy2(4,i) - vx2(4,i)*vy2(3,i);
    vx2(6,i)=vx2(5,i)/sqrt(((vx2(5,i))^2 + (vy2(5,i))^2 + (vz2(5,i))^2));
    vy2(6,i)=vy2(5,i)/sqrt(((vx2(5,i))^2 + (vy2(5,i))^2 + (vz2(5,i))^2));
    vz2(6,i)=vz2(5,i)/sqrt(((vx2(5,i))^2 + (vy2(5,i))^2 + (vz2(5,i))^2));
    vx2(7,i)=vx2(3,i)*vx2(6,i) + vy2(3,i)*vy2(6,i)+ vz2(3,i)*vz2(6,i);
    vx2(8,i)=vy2(3,i)*vz2(5,i) - vy2(5,i)*vz2(3,i);
    vy2(8,i)=vx2(5,i)*vz2(3,i) - vx2(3,i)*vz2(5,i);
    vz2(8,i)=vx2(3,i)*vy2(5,i) - vx2(5,i)*vy2(3,i);
    vx2(9,i)=vx2(8,i)/sqrt(((vx2(8,i))^2 + (vy2(8,i))^2 + (vz2(8,i))^2));
    vy2(9,i)=vy2(8,i)/sqrt(((vx2(8,i))^2 + (vy2(8,i))^2 + (vz2(8,i))^2));
    vz2(9,i)=vz2(8,i)/sqrt(((vx2(8,i))^2 + (vy2(8,i))^2 + (vz2(8,i))^2));
    vx2(10,i)=vx2(3,i)*vx2(9,i) + vy2(3,i)*vy2(9,i)+ vz2(3,i)*vz2(9,i);
    vx2(11,i)=vx2(6,i)*vx2(9,i) + vy2(6,i)*vy2(9,i)+ vz2(6,i)*vz2(9,i);
end
aaa=0;

  for i=1:length(vx2(1,:))
      if vx2(10,i)<mceps && vx2(7,i)<mceps && vx2(11,i)<mceps
          aaa=aaa+1; 
      end
  end
%==========================================================================
%==========================================================================
%Creating a nodelist
%==========================================================================
%==========================================================================

t=1;
for i= 1:length(vx2(1,:))
      node(t,1)= vx2(1,i);
      node(t+1,1)= vx2(2,i);
      node(t,2)= vy2(1,i);
      node(t+1,2)= vy2(2,i);
      node(t,3)= vz2(1,i);
      node(t+1,3)= vz2(2,i);
      t=t+2;
end

%==========================================================================
%==========================================================================
%TRIAL, mceps storing the repeated indices
%==========================================================================
%==========================================================================
count=0;

for i= 1:length(node(:,1))
    for j= i+1:length(node(:,1))
        if abs(node(i,1)- node(j,1))<mceps ...
                && abs(node(i,2)- node(j,2))<mceps ...
                && abs(node(i,3)- node(j,3))<mceps 
           count= count+1;
           node(j,1)=mceps;
           node(j,2)=mceps;
           node(j,3)=mceps;
        end    
    end
end


%==========================================================================
%Remove mceps containing rows
% %==========================================================================
t=1;

for i= 1:length(node(:,1))
  if node(i,:)~=mceps
      node1(t,:)=node(i,:);
      t=t+1;
  end
end


%==========================================================================
%==========================================================================
for i=1:length(node1(:,1))
    Node_list(i,1)=i;
     for j=1:3
         Node_list(i,j+1)= node1(i,j);
     end
end
disp(strcat('Node list is created: ', datestr(now)));



%--------------------------------------------------------------------------
for i=1:length(node1(:,1))
    Node_list(i,1)=i;
     for j=1:3
         Node_list(i,j+1)= node1(i,j);
     end
end

disp(strcat('Nodelist is created: ', datestr(now)));
%==========================================================================
%==========================================================================
%t=1;
%k=1;
element_list= zeros(length(vx2(1,:)),3);
for i=1:length(vx2)
    element_list(i,1)= i;
    for j= 1:length(node1(:,1))
        if abs(vx2(1,i) - node1(j,1))<mceps && abs(vy2(1,i) - node1(j,2))<mceps && ...
                abs(vz2(1,i) - node1(j,3))<mceps
            element_list(i,2)= j;
            %t=t+1;
        elseif abs(vx2(2,i) - node1(j,1))<mceps && abs(vy2(2,i) - node1(j,2))<mceps && ...
                abs(vz2(2,i) - node1(j,3))<mceps
            element_list(i,3)=j;
            %k=k+1;  
        end
    end
end

disp(strcat('Element list is created: ', datestr(now)));

fid= fopen('nodes.txt', 'w');
for i=1:length(node1(:,1))
  fprintf(fid, '%d %d %d\n', round(node1(i,1)*8 +1), round(node1(i,2)*8 +1), round(node1(i,3)*8 +1));
end
   fclose(fid);

fid= fopen('elements.txt', 'w');
for i=1:length(element_list(:,1))
  fprintf(fid, '%d %d\n', element_list(i,2) , element_list(i,3));
end
   fclose(fid);

figure(10);
for i=1:length(element_list(:,1))
  plot3([node1(element_list(i,2),1) node1(element_list(i,3),1)], ...
     [node1(element_list(i,2),2) node1(element_list(i,3),2)], ...
      [node1(element_list(i,2),3) node1(element_list(i,3),3)], ...
       'k-', 'LineWidth',3);
  hold on;
   %axis off;
   %pause(0.5);
end
% saveas(gcf, 'Poisson_5_Voro.png');


%==========================================================================
%==========================================================================
%Determination of Boundary Nodes
%==========================================================================
%==========================================================================
 
xp=1; yp=1; zp=1; xm=1; ym=1; zm=1;
for i=1:length(node1)
    if abs(node1(i,1)-w)<mceps
        XP(xp,1)= i;
        xp=xp+1;
    elseif node1(i,1)<mceps
        XM(xm,1)=i;
        xm=xm+1;
    elseif node1(i,2)==h
        YP(yp,1)=i;
        yp=yp+1;
    elseif node1(i,2)<mceps
        YM(ym,1)=i;
        ym=ym+1;
    elseif node1(i,3)==th
        ZP(zp,1)= i;
        zp=zp+1;
    elseif node1(i,3)<mceps
        ZM(zm,1)= i;
        zm=zm+1;
    end
end
% x=1;
% z=1;
% for i=1:length(node1)
%    if node1(i,1)<1 && node1(i,2)<mceps
%        ZM1(z,1)=i;
%        z=z+1;
%    elseif node1(i,2)<mceps && node1(i,3)<1
%        XM1(x,1)=i;
%        x=x+1;
%    end
% end
%==========================================================================
YF= zeros(1,1);
for i=1:length(YM(:,1))
    if i==1
        YF(i,1)=YM(i,1);
    else
        YM(i-1,1)=YM(i,1);
    end
end
%==========================================================================
fprintf(1,'Number_of_Cells: %d\n', w*h*th);
fprintf(1,'Nodes    : %d\n',length(Node_list(:,1)) );
fprintf(1,'elements : %d\n',length(element_list(:,1)));
fprintf(1,'Total length  : %d\n',  Totlen);
fprintf(1,'Cross-sectional area : %d\n', Area_Strut);
fprintf(1,'Number of Struts : %d\n', (length(vx2(1,:)))/bmelms);
%fprintf(1,'struts   : %d\n',  );

disp(strcat('Boundary struts are determined: ', datestr(now)));
fid = fopen('in.dat','w');
fprintf(fid,'Number_of_Cells: %d\n', w*h*th);
fprintf(fid,'Nodes    : %d\n',length(Node_list(:,1)) );
fprintf(fid,'elements : %d\n',length(element_list(:,1)));
fprintf(fid,'Total length  : %d\n',  Totlen);
fprintf(fid,'Total length with out boundary struts  : %d\n',  Totlen_woutbnd);
fprintf(fid,'Cross-sectional area : %d\n', Area_Strut);
fprintf(fid,'Number of Struts : %d\n', (length(vx2(1,:)))/bmelms);
%fprintf(fid,'struts   : %d\n',  );
fclose(fid);
%==========================================================================
%==========================================================================
%Preparation of input file for ABAQUS
%==========================================================================
%==========================================================================
disp(strcat('Writing into abaqus input file: ', datestr(now)));
fid = fopen('Gauss_10.inp','w');
fprintf(fid, '%s\n', '*Heading');
fprintf(fid, '%s\n', 'Structural Analysis of 3D Voronoi');
fprintf(fid, '%s\n', '**Jobname:3D Voronoi');
fprintf(fid, '%s\n', '*Preprint, echo=NO, model=NO, history=NO, contact=NO');
fprintf(fid, '%s\n', '**');
fprintf(fid, '%s\n', '** PARTS');
fprintf(fid, '%s\n', '**');
fprintf(fid, '%s\n', '*Part, name=AluminumFoam');
fprintf(fid, '%s\n', '*Node');

% To create a node list
%--------------------------------------------------------------------------
for i= 1:length(Node_list)
    fprintf(fid, '%d %s %8f %s %8f %s %8f\n', Node_list(i,1),',', Node_list(i,2) ...
       , ',', Node_list(i,3),',',Node_list(i,4));
end
a=1;
% for i=(length(Node_list)+1):length(Node_list)+length(vx2(1,:))
%     fprintf(fid, '%d %s %8f %s %8f %s %8f\n', i,',', vx2(5,a) ...
%        , ',', vy2(5,a),',',vz2(5,a));
%     a=a+1;
% end
%--------------------------------------------------------------------------
% To define element type and create an element connectivity table
%--------------------------------------------------------------------------

fprintf(fid, '%s\n', '*Element, type=B31');

for i=1:length(element_list)
    fprintf(fid, '%d %s %d %s %d\n', element_list(i,1), ',',element_list(i,2),...
        ',', element_list(i,3));%,',', length(Node_list(:,1))+i);
end
 %-------------------------------------------------------------------------
 %Node sets are created for defining the boundary conditions
 %-------------------------------------------------------------------------
 
 fprintf(fid, '%s\n', '*Nset, nset=xm');
 fprintf(fid, '%d\n', XM);
 
 fprintf(fid, '%s\n', '*Nset, nset=xp');
 fprintf(fid, '%d\n', XP);
 
 fprintf(fid, '%s\n', '*Nset, nset=ym');
 fprintf(fid, '%d\n', YM);
 
 fprintf(fid, '%s\n', '*Nset, nset=yp');
 fprintf(fid, '%d\n', YP);
 
 fprintf(fid, '%s\n', '*Nset, nset=zm');
 fprintf(fid, '%d\n', ZM);
 
 fprintf(fid, '%s\n', '*Nset, nset=zp');
 fprintf(fid, '%d\n', ZP);
 
 fprintf(fid, '%s\n', '*Nset, nset=yf');
 fprintf(fid, '%d\n', YF);
 
%  fprintf(fid, '%s\n', '*Nset, nset=zm1');
%  fprintf(fid, '%d\n', ZM1);
%  
%  fprintf(fid, '%s\n', '*Nset, nset=xm1');
%  fprintf(fid, '%d\n', XM1);
%  
 %-------------------------------------------------------------------------
 %Creation of element sets 
 %-------------------------------------------------------------------------
 for i= 1:((length(vx2(1,:)))/bmelms)
    fprintf(fid, '%s %d\n', '*Elset, elset=SET-', i);
    for j=1:bmelms
     fprintf(fid, '%d\n', (bmelms*(i-1)) + j);
    end
 end
 %-------------------------------------------------------------------------
 %Assigning section and section orientation 
 %-------------------------------------------------------------------------
 for i= 1:(length(vx2(1,:))/bmelms)
  fprintf(fid, '%s %d %s \n' , '*Beam Section, elset=SET-',i,...
     ',material=MATERIAL-1, section=CIRC');
  fprintf(fid, '%d\n', sqrt(Area_Strut/pi));
  fprintf(fid, '%d %s %d %s %d\n',vx2(6,(((i-1)*bmelms)+1)), ',',vy2(6,(((i-1)*bmelms)+1)) ,',',vz2(6,(((i-1)*bmelms)+1)));
 end

 %-------------------------------------------------------------------------
 %Assighing Section Normal(n2 direction)
 %-------------------------------------------------------------------------
  fprintf(fid, '%s\n', '*NORMAL');
  for i=1:length(vx2(1,:))
      fprintf(fid, '%d %s %d %s %d %s %d %s %d\n', i,',',element_list(i,2), ...
          ',',vx2(9,i),',',vy2(9,i),',',vz2(9,i));
      fprintf(fid, '%d %s %d %s %d %s %d %s %d\n', i,',',element_list(i,3), ...
          ',',vx2(9,i),',',vy2(9,i),',',vz2(9,i));
  end
   fprintf(fid, '%s\n', '*End Part');
 %-------------------------------------------------------------------------
 %Assembly
 %-------------------------------------------------------------------------
 fprintf(fid, '%s\n', '**');
 fprintf(fid, '%s\n', '** ASSEMBLY');
 fprintf(fid, '%s\n', '**');
 fprintf(fid, '%s\n', '*Assembly, name=Assembly');
 fprintf(fid, '%s\n', '*Instance, name=AluminumFoam-1,part=AluminumFoam');
 fprintf(fid, '%s\n', '*End Instance');
 fprintf(fid, '%s\n', '*Nset, nset=ym, instance=AluminumFoam-1');
 fprintf(fid, '%d\n', YM);
 fprintf(fid, '%s\n', '*Nset, nset=yp, instance=AluminumFoam-1');
 fprintf(fid, '%d\n', YP);
 fprintf(fid, '%s\n', '*Nset, nset=yf, instance=AluminumFoam-1');
 fprintf(fid, '%d\n', YF);
%  fprintf(fid, '%s\n', '*Nset, nset=zm1, instance=AluminumFoam-1');
%  fprintf(fid, '%d\n', ZM1);
%  fprintf(fid, '%s\n', '*Nset, nset=xm1, instance=AluminumFoam-1');
%  fprintf(fid, '%d\n', XM1);
 fprintf(fid, '%s\n', '*End Assembly');
 %-------------------------------------------------------------------------
 %Material Properties
 %-------------------------------------------------------------------------
 fprintf(fid, '%s\n', '*Material, name=MATERIAL-1');
 fprintf(fid, '%s\n', '*Elastic');
 fprintf(fid, '%8f %s %8f\n', 70.00e9,',', 0.3);
 fprintf(fid, '%s\n', '*Plastic');
 fprintf(fid, '%8f %s %8f\n', 240.0e6,',', 0.0);
 fprintf(fid, '%8f %s %8f\n', 300000.0e6,',', 1000);
 %-------------------------------------------------------------------------
 fprintf(fid, '%s\n', '**BOUNDARY CONDITIONS');
 fprintf(fid, '%s\n', '*Boundary');
 fprintf(fid, '%s %d %s %d\n', 'yf,', 1,',', 6);
 fprintf(fid, '%s\n', '*Boundary');
 fprintf(fid, '%s %d %s %d\n', 'ym,', 2,',', 2);
%  fprintf(fid, '%s\n', '*Boundary');
%  fprintf(fid, '%s %d %s %d\n', 'zm1,', 1,',', 1);
%  fprintf(fid, '%s\n', '*Boundary');
%  fprintf(fid, '%s %d %s %d\n', 'xm1,', 3,',', 3);
 fprintf(fid, '%s %d\n', '*Step, name=Step-1, nlgeom=YES, inc=',500);
 fprintf(fid, '%s\n', '*Static');
 fprintf(fid, '%d %s %d %s %d %s %d\n', 0.001,',',1.0,',', 1e-6,',', 0.1);
 fprintf(fid, '%s\n', '*Boundary');
 fprintf(fid, '%s %d %s %d %s %d\n', 'yp,', 2, ',', 2,',', 0.03);
 fprintf(1, 'Displacement Applied: %d\n', 0.03);
 fprintf(fid, '%s %d\n', '*Output, history, frequency=', 1);
 fprintf(fid, '%s\n', '*Node output, nset = yp');
 fprintf(fid, '%s\n', 'RF2, U2');
 fprintf(fid, '%s\n', '*End step');
 %=========================================================================
 %=========================================================================
 fclose(fid);
 disp(strcat('Program completed: Cheers,Good Day...', datestr(now)));
 %}

