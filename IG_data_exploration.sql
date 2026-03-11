-- 1) How many times does the average user post?

select avg(id) from users where id in
(select count(user_id) from photos group by user_id) 

-- 2) Find the top 5 most used hashtags.

select tag_name from tags where id in (select count(tag_id) as count from photo_tags group by tag_id
order by 'desc' ) limit 5;
 
 -- 3) Find users who have liked every single photo on the site.
SELECT users.id, username, COUNT(users.id) As total_likes
FROM users join likes ON users.id = likes.user_id
GROUP BY users.id
HAVING total_likes = (SELECT COUNT(*) FROM photos);


-- 4)  Retrieve a list of users along with their usernames and the rank of their account creation, 
 -- ordered by the creation date in ascending order.
 
 SELECT ID, USERNAME, CREATED_AT, RANK() OVER( ORDER BY CREATED_AT ASC) AS ACCOUNT_RANK FROM USERS

 
 -- 5) List the comments made on photos with their comment texts, photo URLs, and usernames of users 
 -- who posted the comments. Include the comment count for each photo
  
 -- 6) For each tag, show the tag name and the number of photos associated with that tag.
 -- Rank the tags by the number of photos in descending order.
 
 SELECT t.tag_name, COUNT(pt.photo_id) AS photo_count,
    RANK() OVER (ORDER BY COUNT(pt.photo_id) DESC) AS tag_rank
FROM tags t
JOIN photo_tags pt 
    ON t.id = pt.tag_id
GROUP BY t.tag_name
ORDER BY photo_count DESC;
 
 
-- 7) List the usernames of users who have posted photos 
-- along with the count of photos they have posted. Rank them by the number of photos in descending order.
 
 SELECT USERNAME, COUNT(image_url) as imagecount,
 RANK() over ( order by count(image_url) desc) as image_rank from users 
 join photos on photos.user_id=users.id group by user_id, username order by count(users.id) desc;
 
 -- 8) Display the username of each user 
 -- along with the creation date of their first posted photo and the creation date of their next posted photo.
	 
	 select username, photos.created_at, user_id, lead(photos.created_at) over(partition by user_id) from users
	 inner join photos on users.id=photos.user_id order by user_id;
	 
 
-- 9) For each comment, show the comment text,
-- the username of the commenter, and the comment text of the previous comment made on the same photo.

select username, comment_text, lag(comment_text) over (partition_by photo_id) from users
inner join comments on users.id = comments.id order by photo_id;


 
 -- 10) Show the username of each user along with the number of photos they have posted 
-- and the number of photos posted by the user before them and after them, based on the creation date.
SELECT 
    u.username,
    COUNT(p.id) AS total_photos,
    LAG(COUNT(p.id)) OVER (ORDER BY u.created_at) AS photos_before,
    LEAD(COUNT(p.id)) OVER (ORDER BY u.created_at) AS photos_after
FROM users u
LEFT JOIN photos p 
    ON u.id = p.user_id
GROUP BY u.id, u.username, u.created_at
ORDER BY u.created_at;
 
 
 
 
 
 
 
 
 
 
 
